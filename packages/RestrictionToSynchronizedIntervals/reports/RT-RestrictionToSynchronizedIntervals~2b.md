<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47424#issuecomment-8112704073 -->
Red team round 2 pass b (claude) of 7b5e47a

Verdict: accepted

**Source independence:** 16 passages compared with 2 sources (OAI26BSD at seven groups of locators: Definitions 3.58, 3.59, §3.6.2.5, Definitions 3.63–3.64, §3.7.3.2, Theorem 3.75, Definition 3.79; OAI26lib at the docstrings and comments of nine files), none shared beyond technical phrases of five words ("a nonnegative linear combination of", OAI26BSD line 3643; "a faithful exact functor to", OAI26BSD line 4746); largest share OAI26lib, named in the Locators of all 23 sections against 14 manuscript locators; contents compared with OAI26lib (a file tree, no table of contents) and with OAI26BSD §§3.6–3.7: independent (the manuscript has ray certificates, Definitions 3.63–3.64, before rewards and paths, the roadmap has albums last; the order of Layers 0–6 is forced by the needs of 1.2, 2.4–2.6, 3.10, 4.12, 5.15, 5.16 and 6.17).

**Research link:** the roadmap states the vocabulary (stations, portals, renders) and one hypothesis, the rendering contract, of the arrangement theorem that OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, uses for zeros and rank of elliptic L-functions; README Summary, OAI26BSD Theorem 3.75 and OAI26lib Desk/Luxury.lean, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets published mathematics, personal mathematics and importance for the unrefereed OAI26lib (openai/math), which carries the four headlines (Flags/Tariff, Flags/Prox, Flags/ViewCompact, Desk/Luxury; three opened); Layer 0 restates them over an ordered field. Field: mathematics. No source author is the pull request's author. Layer 0 is statable on Mathlib alone.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding. Two small corrections and two format notes, none blocking. Every line of `README.md`, `Suggested.lean`, the two supplier units, the Lean of the CATZeroSpaces unit and the filed text was read again at this head. The one finding of round 1 and every small correction and note of both round-1 passes were checked against the repaired text; the new derivation in the CATZeroSpaces unit was recomputed line by line. The routes and Checks of Layer 0 and of both units were recomputed, with new instances. All 31 cited files of the formal library were opened this round (round 1, pass b, had opened 10), every cited declaration name was found in its file, and the fourteen manuscript locators were opened again.

Source independence: 16 passages compared with 2 sources (OAI26BSD at seven groups of locators: Definitions 3.58, 3.59, §3.6.2.5, Definitions 3.63–3.64, §3.7.3.2, Theorem 3.75, Definition 3.79; OAI26lib at the docstrings and comments of nine files), none shared beyond technical phrases of five words ("a nonnegative linear combination of", OAI26BSD line 3643; "a faithful exact functor to", OAI26BSD line 4746); largest share OAI26lib, named in the Locators of all 23 sections against 14 manuscript locators; contents compared with OAI26lib (a file tree, no table of contents) and with OAI26BSD §§3.6–3.7: independent (the manuscript has ray certificates, Definitions 3.63–3.64, before rewards and paths, the roadmap has albums last; the order of Layers 0–6 is forced by the needs of 1.2, 2.4–2.6, 3.10, 4.12, 5.15, 5.16 and 6.17).

Research link: the roadmap states the vocabulary (stations, portals, renders) and one hypothesis, the rendering contract, of the arrangement theorem that OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, uses for zeros and rank of elliptic L-functions; README Summary, OAI26BSD Theorem 3.75 and OAI26lib Desk/Luxury.lean, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets published mathematics, personal mathematics and importance for the unrefereed OAI26lib (openai/math), which carries the four headlines (Flags/Tariff, Flags/Prox, Flags/ViewCompact, Desk/Luxury; three opened); Layer 0 restates them over an ordered field. Field: mathematics. No source author is the pull request's author. Layer 0 is statable on Mathlib alone.

## The findings and remarks of round 1 at this head

- **Round 1, pass a, F01 (P1), and pass b, C02: the CATZeroSpaces unit rested on a section no text has.** Repaired. The unit's needs line now reads "*Needs:* Mathlib `le_of_forall_pos_le_add`.", and its route derives Reshetnyak's inequality from its own hypotheses ("which the hypothesis on the points and the triangle inequality give: for any four points … `d₁₃² + d₂₄² ≤ d₁₄² + d₂₃² + 2 d₁₂ d₃₄`"). I recomputed the derivation: with η = d₁₂/(d₁₂ + d₃₄), u = d(a₁, q), v = d(q, a₃), the identity u²/η + v²/(1 − η) − (u + v)² = (u(1 − η) − vη)²/(η(1 − η)) holds; the two uses of the hypothesis (z = a₁, z = a₃) divided by η and by 1 − η sum to ((1 − η)/η)d₁₂² + d₁₄² + d₂₃² + (η/(1 − η))d₃₄² − d₂₄²; and (1 − η)/η = d₃₄/d₁₂ makes the first and fourth terms d₁₂d₃₄ each. The degenerate cases d₁₂ = 0 and d₃₄ = 0 are equalities by the triangle inequality. The quadruple (b′, b, xᵢ, x′ᵢ) gives exactly the bracket of the route. The README's Scope paragraph and its contract entry for CATZeroSpaces no longer mention the Layer 1 section. No new error: the route is the one CATZeroSpaces §1.3 on main writes with a geodesic point, which I opened and compared step by step.
- **Round 1, both passes, C01: `PairLawCone.IsStableUpdate.norm_le` is one step.** Repaired. `Suggested.lean` has 21 declarations, none named `norm_le` or `PairLawCone.norm`; the module docstring's clause on stable updates ends at `owe_le`; README 0.22(a) keeps "norm U(X) ≤ E_w(i ↦ norm X_i)" in prose with no backticked name; the Conventions bullet lists "`PairLawCone.zero`, `PairLawCone.tr`, `PairLawCone.shift`, `seg`, `PairLawCone.dist` and `PairLawCone.owe`", all six declared. No remaining declaration uses a deleted one.
- **Round 1, pass a, C02: the zero-loss clause of 2.6(c) applied a two-index statement to three.** Repaired: "a weight 0 removes its term from fid, so fid(two(t), X, ·) is the fidelity of (X_1, X_2) with the weights (1 − τ, τ), and 0.22(b) for (X_1, X_2) gives that (seg(X_1, X_2, τ), 0) is best for the zero tariff." Correct: res(0) = 0 and res(1 − t) = 1 − res t.
- **Round 1, pass a, N01: spelling of the unit's Lean names.** Repaired: `penalizedBarycenter_gap` and `penalizedBarycenter_dist_le` in the unit's Lean and in its two "Prove" paragraphs, as CATZeroSpaces writes `exists_isFrechetBarycenter_two`.
- **Round 1, pass b, C03: the comparison of 2.5 named no section of VerticalFluxReductionPartII.** Repaired: "plans to add at the end of GraphConnectivityAndFlows Layer 4 and applies in VerticalFluxReductionPartII §4.12". That design has a section 4.12, "Tilted potentials on sectors and their peaks", which applies clause (i) of its planned addition. A comparison, not a need; the direction check is unchanged (below).
- **Round 1, pass b, C04: two texts give their addition to GraphConnectivityAndFlows the id 4.5.** Answered "not actionable in this package", with the reason that this roadmap is earlier in the merge order than VerticalFluxReductionPartII. The reason holds (this roadmap precedes it in `merge-order/ORDER.txt`); settled, see N02.
- **Round 1, pass b, N01: the needs line of 0.23 cited the two units in words.** Applied differently: "CATZeroSpaces Layer 3 (its section 3.5 on penalised barycentres …); GraphConnectivityAndFlows Layer 4 (its section 4.5 on monotone minimisers …)". The line names the ids, both supplier edges are kept by the layer citations, and the section check accepts it (output below). No section of this roadmap is numbered 3.5 or 4.5, and by the README's numbering rule (section N of layer k is k.N, N fixed) none can be.
- **Round 1, pass b, N02: Layer 1 Dependencies lacked HyperfiniteLengthCategoriesPartII §2.6.** Repaired: "HyperfiniteLengthCategoriesPartII §§1.2 and 2.6". That design's 2.6 is "The residue field and the residue map".
- **Round 1, pass b, N03: form of the two units.** Repaired: the CATZeroSpaces unit writes "Prove `…`:" as paragraphs, with `*Needs:*` last as in its 3.4; the GraphConnectivityAndFlows unit has "The target of this section", then `*Needs:*`, then `**Checks.**`, as in its 4.1 and 4.4 on main.
- **Round 1, pass b, question on 3.9(a).** Answered by the source, which I could open this round: in RC/Rich/TupleMint.lean the criterion `Minted.maker` asks that, for each i and each x ∈ α_i, the family with the one value x over the one-point probe is rich, and derives surjectivity of get(i) by lifting that family. So "every family over the one-point probe is rich" is the library's hypothesis, and 3.9(a) is a sufficient criterion for the token mint of HyperfiniteLengthCategoriesPartV §3.13(a), as its route says. No change needed.

## C01 — The ask of 5.16(a) bounds the menu below by "den", which the README names nowhere else

A reader of 5.16(a) meets "den ≤ menu(i) ≤ top for every i" and cannot tell which zone den is: the word occurs once in the README, with no citation, and 5.16's needs line does not list the section that defines it. In the library (ER/Low/Result.lean, the field `range` of `Ask`) it is `z.den`, the den of the sheets of z, which RestrictionSpacesOfStationsPartII §1.4 defines ("Their den is the liner's den if not plain and ⊥ if plain"). The filed text has the same bare word (§16(a), board issue 42327), so the statement is carried as filed; the smallest change is "den(z) ≤ menu(i) ≤ top, den(z) being the den of the sheets of z (RestrictionSpacesOfStationsPartII §1.4(b))", with §1.4 added to the needs line and Dependencies of 5.16.

## C02 — 0.23(b) speaks of "conclusions (i) and (ii)" of CATZeroSpaces §3.5, and the unit has no such labels

0.23(b) and its route say "Its conclusions (i) and (ii) are …", "the inequality of (i) is (gap) … and (ii) is (contraction)". The unit as written names its two statements `penalizedBarycenter_gap` and `penalizedBarycenter_dist_le` and calls them "the first statement" and "the second statement"; (i) and (ii) are the labels of this README's own contract entry. A reader who opens CATZeroSpaces §3.5 finds no clause (i). Write "its first and second statements" (or the two names) in 0.23(b) and its route, or keep (i), (ii) and say "in the numbering of the supplier contracts below".

## N01 — Two names that differ from the texts they point to

"Words with two meanings" says "the album of a signal of InterpolationAtRetainedPlacesPartIII §4.17"; that design's 4.17 defines album(b) for a label b. The contract entry and 0.23 write the title of GraphConnectivityAndFlows §4.5 as "Monotone minimisers"; the unit's heading is "Monotone minimizers". Both citations resolve by their ids.

## N02 — Two adders of the id 4.5 in GraphConnectivityAndFlows

This package's unit and the design of VerticalFluxReductionPartII both take 4.5 at the end of Layer 4: the second to merge renumbers its addition and its citations. This roadmap is the earlier of the two in the merge order.

## Supplier citations

"design" in the third column means the accepted design of that roadmap in the board's packages (it has no package and no pull request yet); "head" means the head of the open pull request that adds the roadmap; "main" the content repository's main branch.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.19 | HyperfiniteLengthCategoriesPartVI §§0.17, 0.18, 0.19 | design, read | yes: joint calculus 0.17(b); 0.18(a), (c), (d); norm of a sum 0.19(a); CAT(0) 0.19(d); sorting 0.19(e) in the form d(X ⊓ Y, Z ⊓ W)² + d(X ⊔ Y, Z ⊔ W)² ≤ d(X, Z)² + d(Y, W)², which is how 0.19(a) and 0.21 (order) apply it | |
| 0.20 | HyperfiniteLengthCategoriesPartVI §§0.17, 0.18, 0.20 | design, read | yes: shift(0, a) = c(a) 0.18(b); shift rules and owe(X, X, a) = max(a, 0)·m 0.18(d); segment and sorting rules of owe 0.20(a) | |
| 0.21 | HyperfiniteLengthCategoriesPartVI §§0.17, 0.18, 0.19 | design, read | yes: d = 0 iff equal 0.18(a); shift formula 0.19(a); four-point estimate 0.19(b), applied at (Y, Z, X_i, X′_i); CAT(0); sorting | |
| 0.22 | HyperfiniteLengthCategoriesPartVI §§0.18, 0.19, 0.20 | design, read | yes: tr shift 0.18(c); d(seg, X) = t·d 0.19(d); bounds of owe and tail 0.20(a) | |
| 0.23 | HyperfiniteLengthCategoriesPartVI §0.19 | design, read | yes: K-valued metric 0.19(c), CAT(0) 0.19(d) | |
| 0.23 | CATZeroSpaces Layer 3 (section 3.5, added by this package) | the unit | yes | C02 |
| 0.23 | GraphConnectivityAndFlows Layer 4 (section 4.5, added by this package) | the unit | yes | N01, N02 |
| 1.1 | HyperfiniteLengthCategories §§3.8, 4.9, 4.13 | design; 4.13 read | yes: extension of sequences 4.13(a), [H] testable 4.13(b) | |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6 | design, headings and 1.2(a), (b) | yes | |
| 1.1 | HyperfiniteLengthCategoriesPartV §§2.5, 2.7, 2.8, 3.11, 3.12 | design, headings | titles fit (rewards; global families; arithmetic; kernels and petit families; rich spaces) | bodies not reread this round |
| 1.1 | HyperfiniteLengthCategoriesPartVI §§1.1, 1.2 | design, read | yes: (B) on probes and (R) in 1.1; (B) on testable types 1.2(a) | |
| 1.2 | HyperfiniteLengthCategories §4.9; HyperfiniteLengthCategoriesPartV §§3.11, 3.12; HyperfiniteLengthCategoriesPartVI §§1.1, 1.2 | design | yes | |
| 2.3 | HyperfiniteLengthCategories §§2.4, 2.5; HyperfiniteLengthCategoriesPartII §§1.1, 2.6 | design, headings | titles fit (internal types; transfer; orders of magnitude; residue field) | |
| 2.4 | HyperfiniteLengthCategories §4.11; HyperfiniteLengthCategoriesPartV §§2.5, 2.8, 3.11; HyperfiniteLengthCategoriesPartVI §1.1 | design | yes | |
| 2.5 | HyperfiniteLengthCategoriesPartVI §§1.1, 1.2 | design, read | yes: Pt(V) is a pair-law cone over R_g; d legal | |
| 2.6 | HyperfiniteLengthCategoriesPartV §§2.7, 2.8, 3.11, 3.13 | design; 3.13 read | yes: retracts of minted families 3.13(a); minima of penalty-like families over stocked families 3.13(c) | |
| 2.6 | HyperfiniteLengthCategoriesPartVI §§1.2, 1.3, 2.5, 2.6 | design; 1.2, 1.3, 2.5 read | yes: detectable 1.3(d); clip fixes boxed points 2.5(e) | |
| 3.7 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9; HyperfiniteLengthCategoriesPartIV §§1.1, 1.2, 1.4; HyperfiniteLengthCategoriesPartV §3.14; HyperfiniteLengthCategoriesPartVI §1.3 | design; III 3.9 read | yes: D(U, V) = 0 iff U ≤ V, III 3.9(c) | |
| 3.8 | ExtractionOfGaussianFlags §3.10 | head | yes: "Flags on a grain: cells, step flags, rounding and meshes" | |
| 3.8 | HyperfiniteLengthCategoriesPartIII §§2.8, 3.12, 3.14; HyperfiniteLengthCategoriesPartIV §§1.2, 2.5, 2.6, 2.7 | design; IV 2.6 read | yes: lift(X, h) = res(a)·h(⊤) − res(b)·h(⊥) + ∫_(a,b] h(X_t)dt, IV 2.6(a), which is the formula 3.8(b) subtracts | |
| 3.9 | ExtractionOfGaussianFlags §3.10 | head | yes | |
| 3.9 | HyperfiniteLengthCategoriesPartV §§3.11, 3.12, 3.13, 3.14, 4.16 | design; 3.13 read | yes: token racks and mints 3.13(a) | |
| 3.10 | ExtractionOfGaussianFlags §3.10 | head | yes | |
| 3.10 | HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartIV §4.12; HyperfiniteLengthCategoriesPartV §3.13; HyperfiniteLengthCategoriesPartVI §3.9 | design; V 3.13, VI 3.9 read | yes: images of minted families when rich families lift, V 3.13(a); projection onto boxed points, VI 3.9(a)–(c) | |
| 4.11 | RestrictionSpacesOfStations §§2.8, 2.9 | head | yes: "Rolls" (ρ_t, ρ_t⁻¹, Im_t, Ker_t), "Depth and free bars" | |
| 4.11 | HyperfiniteLengthCategoriesPartIII §§3.10, 4.15, 4.16, 4.17 | design, headings | titles fit (binary products; hyperfinite products; sums and joins; dimension of a product) | |
| 4.12 | RestrictionSpacesOfStationsPartII §§1.4, 3.16; RestrictionSpacesOfStationsPartIII §2.7 | head | yes: "Motors, chassis and sheets"; "Pages, trials and factories"; "Grids and grid actions" | |
| 4.12 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14; HyperfiniteLengthCategoriesPartV §§2.5, 3.11–3.14 | design | yes: horizon H with 1 ≺ H, II 1.2(a) | |
| 5.13 | HyperfiniteLengthCategoriesPartII §1.1; HyperfiniteLengthCategoriesPartIII §§1.1, 3.9, 3.12, 3.13, 4.15, 4.16 | design; III 3.9 read | yes: elements at a precision, III 3.9(a) | |
| 5.14 | HyperfiniteLengthCategoriesPartIII §§3.10–3.14 | design, headings | titles fit | |
| 5.15 | RestrictionSpacesOfStations §§1.7, 2.8 | head | yes | |
| 5.15 | RestrictionSpacesOfStationsPartII §§1.4, 2.7, 5.19 | head; 1.4 read | yes: V₂(x, p), film(x, p), Vy(x, p), proj(x, p) in 1.4 | |
| 5.15 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.14 | design | yes | |
| 5.16 | GlobalAndLocalRegisters §4.12 | head, (d) and (f) read | yes: cold compiler with A > 0; compiler pairing for (C, H, red, ht) | |
| 5.16 | RestrictionSpacesOfStationsPartII §§1.1, 3.13, 3.16 | head; 3.13(c) read | yes: PricePage(z) for plain plates | C01 (§1.4 for den) |
| 5.16 | RestrictionSpacesOfStationsPartIII §§2.7, 2.9, 2.10, 2.11 | head; 2.11 read | yes: MeshSale with val(height(MM)/unit) ≤ₐ_(Slack_600000000) limit(c) | |
| 5.16 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14; HyperfiniteLengthCategoriesPartIII §3.10; HyperfiniteLengthCategoriesPartV §1.1 | design | yes: scales as equivalence classes II 1.2(b); Slack_i in II 5.14(d) | |
| 6.17 | RestrictionSpacesOfStationsPartII §3.13 | head | yes | |
| 6.18 | ExtractionOfGaussianFlags §§2.6, 2.9 | head | yes: "Ray certificates and outputs" (lanes of Slack_690000000 slots); "Templates, concerts …" | |
| 6.18 | RestrictionSpacesOfStationsPartIII §§2.10, 2.11 | head | yes: "Synchronised cuts"; "Good cuts, totality, boundedness and mesh sales" | |
| unit 3.5 (CATZeroSpaces) | Mathlib `le_of_forall_pos_le_add` | pin: the additive form of `le_of_forall_one_lt_le_mul`, Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean | yes: a dense linear order, a monoid, `ExistsAddOfLE`, `AddLeftReflectLT`, all of which a linearly ordered field has | |
| unit 4.5 (GraphConnectivityAndFlows) | GraphConnectivityAndFlows §4.1 | main | yes: `TauCeti.IsSubmodular`; minimisers closed under ⊔ and ⊓ (`TauCeti.IsSubmodular.isSublattice_minimizers`) | |

Comparisons only, each found: CATZeroSpaces §§1.3, 3.2, 3.4 (main, read); FirstOrderOptimization §3.2 "The proximal map" (main); ExtractionOfGaussianFlagsPartII §5.19 (head; tariff(x) = fineRate·(5x − x²)); InterpolationAtRetainedPlacesPartIV §5.23 (design; club(p)); InterpolationAtRetainedPlacesPartIII §4.17 (design; N01); VerticalFluxReductionPartII §4.12 (design).

## Declarations of Suggested.lean

Context after `namespace PairLawCone`: `{K} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {P} [Lattice P] [Add P] [SMul K P]`; `seg` and `IsWeights` carry their own binders. Every theorem carries `C`, `hw : IsWeights w` and, where a tariff occurs, `hrate`. Models: M₁ = K with weight 1; W = K² with weights (1, 2), m = 3; E = K² with weights (1, 1), m = 2.

| declaration | README | instances tried | values on each side | result |
| --- | --- | --- | --- | --- |
| `JointLaw` | Conventions; HyperfiniteLengthCategoriesPartVI §0.17 | W, the pointwise law; (O) at (x, y, z, u) = (1, 0, 0, 3) | xy + zu = 0 ≤ min·min + max·max = 0 + 3 | the 19 fields are clauses (i)–(iii) of that 0.17, compared one by one |
| `PairLawCone` | same | W; the one-point cone | √4 = 2, √(−1) = 0 from `sq_sqrt`; m = 0 forces one element | (J), (A), (S), (O) as there |
| `seg` | 0.19 | M₁, X = 0, Y = 1, t = 3 | τ = 1, value 1; unclamped (−2)•0 + 3•1 = 3 | clamped |
| `IsWeights` | Conventions | (1/2, 1/2); (2, −1); empty ι | sum 1 and ≥ 0; sum 1 with a negative entry; sum 0 | second and third excluded |
| `zero`, `tr`, `shift` | Conventions | W, X = (1, 0) | tr X = 1; shift(X, 2) = (3, 2), tr = 7 = 1 + 2·3 | tr shift(X, a) = tr X + a·m |
| `dist` | Conventions | W, X = (1, 0), Y = (0, 3) | 1 + 18 − 0 = 19 | d² = Σ w(x − y)² |
| `owe` | Conventions | W, same X, Y, a = 1 | tr(2, 3) − tr Y = 8 − 6 = 2 = 1·2 + 2·0 | direction as in §0.17 there |
| `fid` | 0.21 | M₁, w = (1/4, 3/4), X = (0, 4) | fid(3) = 3/2; fid(0) = 6 | least at the mean 3 |
| `IsTariff` | 0.21(b) | "c = 0"; "L(X) = c" for L = \|x₁ − x₂\| on E; "c = norm(X)²" | five fields hold; hold (inf_sup at (1, 0), (0, 1): 0 + 0 ≤ 2); shift fails (norm(c(1))² = m ≠ 0) | a real class |
| `IsBest` | 0.21(c) | E, L = \|x₁ − x₂\|, w = δ, X = (2, 0) | Y = (1, 1), c = 0, objective 1 against 2 at Y = X | determined |
| `IsStableUpdate` | 0.22 | the weighted mean on M₁; the constant map 0 | mean: all four fields; 0: tr 0 = 0 ≠ E_w tr X | zero map excluded by `tr_eq` |
| `IsBest.gap` | 0.21(c) | M₁, zero tariff, w = (1/4, 3/4), X = (0, 4), Z = 0; E as above, Z = X | 0 + 3/2 + 9/2 = 6 ≤ 6; 0 + 1 + 1 = 2 ≤ 2 + 0 | true (equalities) |
| `IsBest.unique` | 0.21(c) | two bests | gap and bestness: D²/2 ≤ 0, then c ≤ e ≤ c | true |
| `IsBest.tr_eq` | 0.21(c) | M₁ as above; E as above | 3 = (3/4)·4; 1 + 1 = 2 + 0 | true; needs Σ w = 1 (README Check: 1 against 2) |
| `IsBest.dist_le` | 0.21(c) | M₁, X′ = (4, 4); E, X′ = (2, 1) | d(3, 4) = 1 ≤ (1/4)·4; Y′ = (3/2, 3/2), d = √(1/2) ≤ 1 | true |
| `IsBest.le_of_forall_le` | 0.21(c) | E, X = (2, 0) ≤ X′ = (2, 1) | (1, 1) ≤ (3/2, 3/2) | true |
| `isStableUpdate_of_isBest` | 0.22(a) | zero tariff on M₁ | U = weighted mean | true; needs (0, 0) best and uniqueness for `map_zero` |
| `IsStableUpdate.shift_eq` | 0.22(a) | mean on M₁, w = (1/4, 3/4), a = (4, 0) | U(shifted) = U(X) + 1 = shift(U X, E_w a) | true; max_i a_i = 4 would be wrong |
| `IsStableUpdate.owe_le` | 0.22(a) | mean on M₁, w = (1/2, 1/2), X = (0, 2), Y = (2, 0), a = 0 | owe(1, 1, 0) = 0 ≤ (0 + 2)/2 | true |
| unit `penalizedBarycenter_gap` | CATZeroSpaces §3.5 | ℝ, L = \|y\|, one point x = 2, w = 1 | b = 1, G(b) = 3/2; y = 0: 2 ≤ 2; y = 3: 7/2 ≤ 7/2; y = −1: 7/2 ≤ 11/2 | true |
| unit `penalizedBarycenter_dist_le` | CATZeroSpaces §3.5 | same L, x = 2 and x′ = 1/2 | b = 1, b′ = 0: 1 ≤ 3/2 | true |

The recorded elaborated types of the 21 declarations were compared with the README statements: no binder is lost, and the README's generality (a linearly ordered field with a square-root map, a finite index type, weights ≥ 0 of total 1) is the Lean's.

## The adversarial pass: README targets and the units

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.19(a) | route; W, X = (1, 0), Y = (0, 3) | (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = 0; 18 + 1 = 19 = 1 + 18 | true | none |
| 0.19(b) | reflection in n = (1, 1, −2); route for action, sums, joins, right inverse | R(0, 0, 1) = (2/3, 2/3, −1/3); d(f(a•X), a•fX)² = 2a²norm² − 2a·a·norm² = 0; 2d(b, f(X ⊔ Y))² ≤ 0 | true; monotonicity needed | none |
| 0.20(a), (b) | φ = 1 on 0 < \|u\| ≤ 1; owe(i(X), X, b), b ≤ 0, submodular by the pairs {p, q} and {q + δ, p − δ} of equal sum | f(clip((3, 0), 1)) = 1 > 0; the second pair is more spread, hinge convex | true | none |
| 0.21(a)–(c) | the lemma at t = (a − b)/(a − b + \|k\| + 1); the instances above; four-point estimate at (Y, Z, X_i, X′_i) | \|k\|t < a − b; D² ≤ D·E_w d(X_i, X′_i) | true | none |
| 0.21 Checks | (1/2, 1/4, 1/4) on (0, 4, 8) and (0, 4, 12); soft thresholding; order; median | 3 and 4, d = 1 = (1/4)·4; Y = (1/2, −1/2), 3/8 against 1/2; Y′ = (1/2, 1/2); fid(0) = 3/2 > 1 | all true | none |
| 0.22(a), (b) | shifts through a + \|a\|; τ = 1/2, X = (0, 2) | d(shift(U X, E a), U X″)² = d² − (E a)²m ≤ 0; fid = 1/2 | true | none |
| 0.23(a)–(c) | E, L = \|x₁ − x₂\|, X = (2, 0), X′ = (2, 1) | meet (1, 1) minimises G_X, join (3/2, 3/2) minimises G_X′; W = 1 gives (gap) | true | C02 |
| 1.1, 1.2 | "I is empty"; "x constant" on {1, 2}; m(V) = 0 | a club; fails splitting; one point | true; `Club` in RC/Rich/Club.lean has exactly the three clauses | none |
| 2.3 | w = (ε, 1 − ε, 0); two(1) | E_w f = f(2); f(2) | true | none |
| 2.4 | owe(X, X, a), a > 0 | a·m ≠ 0 at X = 0 | min(a, 0) right | none |
| 2.6 | weight 1: X_p = c(0), Y = c(3); X_p = c(3); two(t) with res t = 1/2, X = (c(0), c(2), c(5)) | 1/2 ≤ 9/2; 0 rises to 2; best point c(1), X_3 unused | true | none |
| 3.7, 3.8 | D(⊥, ⊤); one cell of mass 1; δ < 0; a = 1/2, b = 1 | 0; equality; δ·h ≤ 0 ≤ cross; (1/2)D ≤ D | true; (b) agrees with the lift formula of HyperfiniteLengthCategoriesPartIV §2.6(a) | none |
| 3.9, 3.10 | `Minted.maker`, `Minted.tuples`, `view_stock` in the library | hypotheses read: one-point families rich; I testable, D of level 0 testable and legal, petit families rich; full stock and g < G | as the README states them | none |
| 4.11 | (ℤ/p³)²; ℤ/p ⊕ ℤ/p² | 2(3 − t); dims 3, 1, 0, increments 2, 1, 0; (3/2, 2) gives 3, 1, 0 | true as worded | none |
| 4.12 | v(G) = √(log H); `Pocket`, `Chassis.Solvent`, `Anchorage`, `Station` read | v(G)³ > log H; fields stock, warm, height, red₂; solvent, pocket; anchor, grid | true | none |
| 5.13, 5.14 | a portal with unit 1 and one index; mapping and cancellation | view_β∘shot(F) = f∘view_α: F injective gives f injective; cancel f for γ, α; q = shot(F)p for β, γ; α defined as f⁻¹∘view_β∘shot(F) matches with dim F(U) = dim U | true | none |
| 5.15 | `Render` read field by field | six portal families, five gentle; tray, film, cost, permit; 22 mapped operations; double; pair | the README's list is the structure's | none |
| 5.16 | `Ask`, `Outcome`, `factory`, `meshSale` read | 18 and 15 fields; factory from a proof of PricePage; L = SlackS 600000000 | as the README | C01 |
| 6.17 | `Luxury`, `luxury` | ∀ ask, pocket scale → ∃ outcome ∀ p : PricePage, Anchorage(factory p) | the README's statement | none |
| 6.18 | `Album` | book on V(1); side : Temp → Lane(lanes) → ℝˢ → zones; good; cut at width 1 | the README's definition | none |
| unit 3.5, route of the first statement | t = min(ε/(k + 1), 1/2) | k·t ≤ ε·k/(k + 1) < ε | true | none |
| unit 3.5, Reshetnyak step | ℝ, (0, 1, 3, 2); d₁₂ = 0 | 9 + 1 = 10 = 4 + 4 + 2; equality | true | none |
| unit 3.5, comparisons | 3.2 and 3.4 on main | G_x is midpoint (W/2)-strongly convex (c/4 = W/8), so 3.2 gives G(b) + (W/2)d² ≤ G(y); 3.4 minimises Σ wᵢd², the same minimisers | true | none |
| unit 4.5, statement and route | {0 < 1}² with f(x, θ) = (x₁ + x₂ − 2θ)²; direct proof; the three cases of F on L × {0 < 1} | 0 ≤ 2 at ((1, 0), (0, 1)); 0 ≤ 8 at ((1, 1), (0, 0)); minimisers (0, 0) ≤ (1, 1); f(a ⊔ b, θ′) ≤ f(b, θ′) by cancelling f(a ⊓ b, θ) | true | none |
| unit 4.5, the tilt example | θ′ ≤ θ, μ monotone and modular | left − right = (θ′ − θ)(μ(a ⊔ b) − μ(b)) − defect ≤ 0 | true | none |
| unit 4.5, Checks | (x − θ)², −(x − θ)², 0 on {0 < 1} | 0 ≤ 2; 0 > −2 with minimisers reversed; 1 ≰ 0 | true | none |

## Verified sound

**Counts.** Declarations read: 21 of 21 in `Suggested.lean`, 2 of 2 in the Lean of the CATZeroSpaces unit. Targets read: 23 sections and 2 supplier units. Locators verified: 14 of 14 into OAI26BSD (number, title and page: Definitions 3.58 and 3.59 at OAI26BSD lines 3643 and 3649, page 74 with 3.59 running onto page 75, whose running head prints 75; §3.6.2.5 line 3957; 3.63 and 3.64 lines 4263 and 4283; 3.69 line 4510; 3.71 line 4561; §3.7.3.2 line 4634; 3.74 line 4698; Theorem 3.75 line 4740; 3.76–3.78 lines 4799, 4826, 4832; 3.79 line 4937); 31 of 31 files of OAI26lib opened, every declaration name of every Locators line found in its file, and the definitions of 1.1, 3.7, 3.9, 4.12, 5.13, 5.15, 5.16, 6.17 and 6.18 compared field by field. Checks tested: 44 of 45 recomputed (37 of the README's 38 and the 7 of the two units), none false, none vacuous; the Check of 6.18 rests on clause (5) of a good cut in RestrictionSpacesOfStationsPartIII §2.11, which I did not reread this round. Sibling citations checked: the 42 rows above. Library declarations checked at the pins: 9 of 9 (`le_of_forall_pos_le_add`, `Convexity.StdSimplex`, `IsometryEquiv.toRealLinearIsometryEquivOfMapZero`, `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`, `TauCeti.IsSubmodular.isSublattice_minimizers`, `TauCeti.moreauYosidaResolvent`, `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent`, `TauCeti.PenalizedConvex.subsingleton_moreauYosidaResolvent`). `isMinOn_sup_inf` asks for `[Add K] [Preorder K]`, addition monotone and order-reflecting on both sides, minimality of a on s and of b on t, a ⊔ b ∈ t and a ⊓ b ∈ s: the unit's route supplies exactly these.

**Dependency check.** Output: `depcheck: 169 roadmaps, 961 edges, 0 problem(s)`. No UPWARD or CYCLE line.

**Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 6b5bb27)` and `sections: 0 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

**What the pull request changes.** Only the package folder: README, Suggested.lean, metadata, additions.json, three files under additions/ and two reports. No machine path, no pull-request number, no `lemma`, no `set_option`, no sorry'd data, no `True` placeholder, no gap token and no "must provide" in the README, the Lean file or the units.

**Headline theorems.** (1) Best points of a tariff (0.21(c)): stated, five theorems, with the three laws of stable updates (0.22(a)) they feed. (2) The proximal point (2.6(c)), (3) box stock of views (3.10(c)), (4) the rendering contract (6.17): each named in the module docstring as not statable, with the missing carriers; neither pinned library has pair-law cones, arenas, length categories, plates or factories, and nothing stands in for them. Padding probe: none of the eight theorems is one tactic from the definitions or the library (`unique`, `tr_eq`, `dist_le` and `le_of_forall_le` need (gap) and the geometry of the cone; `isStableUpdate_of_isBest` needs the best point (0, 0) with uniqueness; `shift_eq` and `owe_le` need the route of 0.22(a)).

**The supplier units as additions.** Each states its result in its supplier's generality, sits after the last unit of its layer (3.4 on main; 4.4 on main), takes the next free id (no sentence of CATZeroSpaces or GraphConnectivityAndFlows on main reserves or cites 3.5 or 4.5), has the form of the unit before it, carries no record line, no source line and no gap, and derives its statement in its route from its hypotheses and from pinned declarations. GraphConnectivityAndFlows' `Suggested.lean` carries no signature for Layer 4, so the second unit owes none. No roadmap on main or at an open head, and neither pinned library, states either result (searched by object: monotone minimisers, increasing differences, penalised barycentres; the pinned resolvent inequality is real-valued).

**Status of the contract.** `luxury : Luxury` in ER/Desk/Premium.lean is a three-line term from `Low.solve`. A text search of the 279 cached files of the folders RankCircuits/{Rich, Flags, HX, NSA, Dynamo}, RankCircuits/Rectangle/{Solvent, Port}, EllipticRank/Low and the three Desk files found no `sorry` and no `axiom`. Nothing was built.

Filed text: 18 sections and the additions A1 and A2 compared (board issue 42327); departures: none. The route of A1(ii) is carried as corrected (corrected: round 1, pass a, F01: the filed citation of a section no supplier text has is replaced by the derivation; statements (i), (ii) and their hypotheses as filed). The renamings (Pin = {1, 2, 3}, δ, ε, σ, α, β, γ, lw, resX, proj) are declared in the Conventions and change no statement; every status is as filed; A1 stands at the end of CATZeroSpaces Layer 3 as §3.5 where the filed text says "to §3.4", by the rule that an addition is appended to its layer. The filed Scope paragraph also names a third headline of the family, the soundness of the rolling in its eighth part; it is no statement of this part and no hypothesis of it uses the contract, and the README does not name it.

## Not verifiable

- The sections of HyperfiniteLengthCategories and its Parts II–VI are read in accepted designs on the board; those roadmaps have no package yet, and their statements may still move. Where the table says "headings", the title was matched and the body was not reread this round.
- "Proved in the collection's Lean development" was checked by reading terms and by a text search for `sorry` and `axiom`; nothing was built, here or by the roadmap.
- I ran no Lean. The elaborated types were read as recorded, and that the unit's two declarations elaborate after the last line of CATZeroSpaces' `Suggested.lean` is the repair's report; I read the declarations and found no binder or notation that would fail there.
- The route of 3.9(b) (status T2) was compared with the term of `Minted.tuples` in outline only.
- The filed text of §5 ends inside the remark on addition A2; the unit for GraphConnectivityAndFlows was judged on its mathematics.

## Source issues

- none

## For the human reviewers

- **Licence.** `IsTariff`, `IsBest` and `IsStableUpdate` of `Suggested.lean` have the clauses of `Tariff`, `Best` and `Stable` in openai/math, lean/OAI/NumberTheory/RankCircuits/Flags/Tariff.lean, under other names and over a general field; the filed text says the repository is Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7b5e47a3a6f7dda895971a6e31268446b43ce205", "job": "RT-RestrictionToSynchronizedIntervals~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x75"} -->
