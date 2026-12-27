<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47339#issuecomment-8108715614 -->
Review (claude) of 5bd35a4

Verdict: accepted

**Source independence:** 13 passages compared with 2 sources (7 of OAI26BSD at the locators above, 6 docstrings of the formal library against the definitions of 0.19, 2.4, 3.9, 4.12, 5.13, 6.18), none shared beyond lists of hypotheses of three or four words; largest share OAI26lib, 23 of about 40 locators; contents compared with OAI26lib (a file tree, no table of contents: the layers do not follow its folders) and with §§3.6–3.7 of OAI26BSD: independent.

**Research link:** The roadmap states the vocabulary and one hypothesis of the arrangement theorem that the OpenAI Math Release manuscript on the Birch and Swinnerton-Dyer conjecture (OpenAI, 2026) and its formal library use for zeros and ranks of elliptic L-functions; its minimisation layer is the ordered-field form of barycentres and resolvents in CAT(0) spaces. Rests on the README and OAI26BSD §§3.6–3.7.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics and of fit for Layers 1–6, carried by openai/math (unrefereed, files read at commit 25d68c0). Field: mathematics. Layer 0 reads the same development's statements over an ordered field, proved here in full. No author of a source matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no statement, route, Check or supplier citation that I recomputed or opened is false, the two planned supplier sections are general, correctly placed and stated nowhere else, and every numbered section of the filed text is carried with its status. There are four small corrections (an owner misnamed in the Summary, a sentence about a supplier that the supplier does not contain, a clause pointer, and a Check whose argument omits one case) and three format notes; none blocks, and the package stage applies them.

There are no findings.

## C01 — The Summary says ExtractionOfGaussianFlags gives grains, but grains are HyperfiniteLengthCategoriesPartIV's

A reader placing the roadmap from the Summary alone looks for grains in the wrong supplier. The fourth paragraph of the Summary (line 13) reads "ExtractionOfGaussianFlags gives grains and books", while the Notation bullet of the Conventions (line 36) and the Scope (lines 656–657) give grains to HyperfiniteLengthCategoriesPartIV §1.1 and only "temperatures, lanes, concerts, books, cells, picks, rounding and meshes" to ExtractionOfGaussianFlags. I opened both: HyperfiniteLengthCategoriesPartIV has the section "1.1 Grains", and ExtractionOfGaussianFlags §3.10 is "Flags on a grain: cells, step flags, rounding and meshes", which takes the grain as given.

The smallest change: "ExtractionOfGaussianFlags gives books and the cells and meshes of a grain".

## C02 — The Locators of 3.8 say that ExtractionOfGaussianFlags names the file of mass floors as this roadmap's; it does not

The last sentence of the Locators of 3.8 (line 390), "ExtractionOfGaussianFlags names this file as this roadmap's", sends a reader to a passage that is not there. I searched ExtractionOfGaussianFlags at its open head and in its board package for the file (Flags/Extract), for "mass floor" and for every mention of this roadmap: it names RestrictionToSynchronizedIntervals twice, both times as a user of its stackable test, and never mentions the file or mass floors.

The smallest change: delete the sentence, or replace it by what is true and checkable, "ExtractionOfGaussianFlags §3.10 states cells, masses and meshes and no mass floor".

## C03 — The Conventions place the clauses (gap) to (order) in 0.21(b); they are in 0.21(c)

The "Formal statements" bullet (line 42) announces for the Lean file "the clauses (gap), (unique), (trace), (contraction) and (order) of 0.21(b)". In 0.21, (b) defines tariffs (line 104) and the five clauses are the list under (c) (lines 105–112); every other pointer to them in the text says 0.21(c) (0.22(a), 0.23(b), (c)). Write "of 0.21(c)".

## C04 — The Check "Equal lengths are needed" of 4.11 excludes two pairs (B, m) and omits the one that fits

The Check (line 465) argues that ℤ/p ⊕ ℤ/p² is not free because "a free bar with Bm = 3 has dim ρ_1 = (B − 1)m, which is 2 for (B, m) = (3, 1) and 0 for (1, 3)". The definition it tests, Free(U, B, m) of RestrictionSpacesOfStations §2.9, asks dim ρ_t(U) = (B − t⁺)⁺·m with B ≥ 0 in the scalars, and (B, m) = (3/2, 2) meets it at every integer time: (3/2)·2 = 3 at t = 0, (1/2)·2 = 1 at t = 1, and 0 at t ≥ 2, which are the lengths 3, 1, 0 of M, pM, p²M. So the two pairs listed do not exhaust the candidates, and an implementer who takes the Check literally gets a false non-example in a model where B may be a half-integer.

The conclusion is true for integral lengths, which is what the classical half of RestrictionSpacesOfStations §2.9 means (free bars of length B are the modules of type (B^m)). The smallest change is to say so: "for a natural number B, Bm = 3 leaves (3, 1) and (1, 3)", or to argue by the depth increments 2, 1, 0 of ℤ/p ⊕ ℤ/p², which are not of the form m, …, m, 0, … with B equal steps.

## N01 — The *Needs:* lines name the HyperfiniteLengthCategories parts and send the reader to the layer's Dependencies for the sections

Every *Needs:* line ends "and the sections of HyperfiniteLengthCategories… that the Dependencies of this layer list for this section" (the convention is stated at line 34). The sections are all listed, signed, in the Dependencies paragraphs, and the section check passes; but the line the schedule reads carries no section of those six roadmaps. The supplier packages of the same family (RestrictionSpacesOfStations §2.8, for instance) list them on the line itself. Would the author move the lists onto the lines at the package stage?

## N02 — Five phrases refer to the filing: "the filed text" (lines 37, 418), "filed targets" (line 641), "its filed §12" (line 311)

A reader of the roadmap a year on has no filed text. Say "the short references write d for ε", "planned roadmaps", "VerticalFluxReductionPartII §12 (planned)".

## N03 — "Tariff" has a second meaning in the family that "Words with two meanings" does not list

ExtractionOfGaussianFlagsPartII §5.19 ("Load, tariff and plateaus") defines tariff(x), a scalar function on [0, 2]; here a tariff (0.21(b), 2.5(a)) is a relation between points and prices. One clause in the bullet at line 38 would separate them.

## Questions for the author

- The "Formal statements" bullet plans a pair-law cone structure "written in this roadmap's namespace after HyperfiniteLengthCategoriesPartVI §0.17", and HyperfiniteLengthCategoriesPartVI's own Conventions plan the same structure in its Lean file. Is the intention two declarations of one structure under two namespaces, with the docstring here saying that the owner is HyperfiniteLengthCategoriesPartVI? I could not check either Lean file: neither exists yet.
- 1.1(a) says a rich space whose live families include those over empty types "is a club". The library's club has a carrier type α and a rich space a carrier |U|; is the club meant on |U|, with map(·, mark) giving the clubs on the types with a rich law? I read HyperfiniteLengthCategoriesPartV §3.12(a) and the library's Club, and the sentence is true in that reading; the README does not say which carrier.

## Verified sound

**Automatic checks.** Dependency check: `candidate: RestrictionToSynchronizedIntervals is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartIII (the intake inserts it when its design is accepted)` and `depcheck: 169 roadmaps, 962 edges, 0 problem(s)`: no UPWARD or CYCLE line. Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 6b5bb27)` and `sections: 0 finding(s) against 39a1bd7a82ef`. This lane does not elaborate, and a design has no Lean file: nothing was elaborated.

**Principles.** No route-specific shortcut: the arena statements with three weights (2.3–2.6) stand beside the general forms over a linearly ordered field and a finite index type (0.19–0.23). No roadmap is planned again: pair-law cones stay HyperfiniteLengthCategoriesPartVI's (§§0.17–0.20, opened), and 0.19–0.23 state only what that roadmap does not (segments from two distance bounds, the Pythagorean identities, embeddings, cone losses, tariffs, best points, stable updates). Supply is one-directional. No computational algorithm, no copied passage, no `set_option`, no sorry'd data (no Lean file at this stage).

**Sources: the seeded sample.** All 30 files of the formal library that the README names are in the sources cache at commit 25d68c0; none contains `sorry`, `axiom` or `native_decide`. For the sampled sections I opened the file and matched every declaration named in the Locators and every hypothesis of the statement:

- 0.19, 1.2: Flags/Iso.lean (eq_seg with both bounds and 0 ≤ t ≤ 1; d_sq_join, d_sq_meet, d_sq_chain; Embeds with the three fields d, mono, const; its 20 lemmas; Iso with nine fields; the law of the four-tuple; Group and MulAction instances).
- 0.20, 2.4: Flags/Loss.lean (Convex; Loss with eight fields; const, clip, sort_shifted; scale with max a 0; AddCommMonoid; sum_apply; pull along U.Iso V; owe with min a 0).
- 0.21, 0.22, 2.5: Flags/Tariff.lean (all 31 names of the Locators; le_by_small is already stated there for every linearly ordered field; the route of each clause agrees with the README's).
- 0.23: stated for no general K in the library, as the README says; checked by computation (below).
- 1.1: Rich/Club.lean (Club with member, empty, pull, split; map; space; viaKernel; Preserves; guard; penaltyClub), Rich/Plots.lean (bounded_large by the route of 1.1(c); the rich and two-way lemmas; ptClub), Rich/Gates.lean (gates).
- 2.3: Dynamo/Weights.lean (Pin, Distribution, Weights, avg, E, res_spec, E_approx, res_avg, two, E_two, unary; the strict and the ≤ₐ, =ₐ instances).
- 2.6: Rich/Box.lean (BoxStock, minted_box, minted_box_petit, stocked_box) and Flags/Prox.lean (BoxCompact extends BoxStock with no field; all 17 names; map_prox needs box stock of the target arena, as 2.6(c) says).
- 3.9: Rich/TupleMint.lean (Minted.maker, Minted.tuples with its testable types of level 0 and the hypothesis "petit families are rich"), Rich/Stock.lean (rich_repair, slotRepair, minted_on, minted_on_petit, stocked_on, min_on_stock), Rich/Round.lean.
- 3.10: Flags/ViewCompact.lean (project_round, exists_project_on, view_stock with g < G and full stock).
- 5.13: Low/Tune.lean, Low/Portal.lean, Low/Frames.lean (shot_mono, shot_epi). 5.14: Low/Twin.lean and Low/Frames.lean (all 20 names; exists_left needs both F and f injective, exists_right both surjective, as 5.14(c) says).
- 5.16: Low/Result.lean (Ask with 18 fields, Outcome with 15, trial, factory with unit 1 from the render, meshSale with L = SlackS 600000000). Also read: Low/Render.lean against 5.15 (the 22 mapped operations, the five gentle portals, double and pair), Desk/Luxury.lean and Desk/Premium.lean against 6.17, NSA/Pocket.lean, Rectangle/Solvent.lean, Rectangle/Port.lean against 4.12.
- 6.18: Desk/Album.lean (book on V 1, side indexed by temperatures, lanes and ℝˢ, legal, good, cut).
- The manuscript: OAI26BSD Definition 3.58 (line 3643, p. 74), Definition 3.59 (line 3649, pp. 74–75: uniqueness, gap, boxes, contraction under any coupling, packing, mutuality, equivariance, as 2.5 and 2.6 report), §3.6.2.5 (line 3957, p. 81: an iterated update, the box removed by clipping), Definitions 3.63 and 3.64 (lines 4263 and 4283, p. 87), 3.69 (line 4510, p. 91), 3.71 (line 4561, p. 92), §3.7.3.2 (line 4634, p. 94), 3.74 (line 4698, p. 95), Theorem 3.75 (line 4740, p. 96), Definition 3.79 (line 4937, p. 100). Printed page numbers read from the running heads. The author flagged no locator as unverified.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.19(a) segment from two bounds | general; one-point model X = 0, Y = 2, t = 1/2, Z = −1 | (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = t(1 − t)D²(t + 1 − t − 1) = 0; d(X, Z) = 1 ≤ 1, d(Y, Z) = 3 > 1 | holds; Check true | none |
| 0.19(a) Pythagorean identities, chain | weights (1, 2), X = (1, 0), Y = (0, 3); triples (0, 1, 2), (0, 2, 1) | 18 + 1 = 19 = 1 + 18 = d(X, Y)²; 1 + 1 ≤ 4; 4 + 1 = 5 > 1 | holds | none |
| 0.19(b) embeddings | action a ≥ 0 and a < 0; sums; joins; right inverse; reflection along n = (1, 1, −2); shift by 1; diagonal K → K² with weights (1/2, 1/2) | a²n² + a²n² − 2a·a·n² = 0; N + N − 2N = 0 with N = norm(X)² + norm(Y)² + 2π(X, Y); 2d(b, f(X ⊔ Y))² ≤ 0; R(0, 0, 1) = (2/3, 2/3, −1/3), ⟨c(a), n⟩ = 0; norm(shift(0, 1))² = m; (x − y)²·1 on both sides | holds; each hypothesis needed | none |
| 0.20(a), (b) cone losses | L = \|x₁ − x₂\| on two points; φ = 1 on 0 < \|u\| ≤ 1; (−1)•L; owe(i(X), X, min(a, 0)) | at (1, 0), (0, 1): 0 + 0 ≤ 2; f(clip((3, 0), 1)) = 1 > 0 = f((3, 0)); owe(0, 0, b) = max(b, 0)m = 0 for b ≤ 0; shift rule a + s − s | holds; submodularity needed | none |
| 0.21(c) gap, unique, trace, contraction, order | lemma with t = (a − b)/(a − b + \|k\| + 1); weights (1/2, 1/4, 1/4), inputs (0, 4, 8) and (0, 4, 12); L = \|x₁ − x₂\|/4, X₁ = (1, −1), X′₁ = (1, 0); weights (1, 1); weights 1/3 on (0, 0, 3) | \|k\|t < a − b; means 3 and 4, d = 1 = (1/4)·4; Y = (1/2, −1/2), value 3/8 against 1/2 and 1/2, gap 3/8 + 1/8 = 1/2; Y′ = (1/2, 1/2), d(Y, Y′)² = 1/2 = d(X₁, X′₁)²; Σ w tr X = 2 ≠ 1; fid(0) = 3/2 > 1 = fid(1) | holds; all five Checks true | none |
| 0.22(a) stable updates | shifts a ≥ 0, then a and \|a\|; owe, tail through Z₀; w = (1/2, 1/2), a = (0, 2) | d² − 2(E a)²m + (E a)²m ≤ 0; shift(U Xᵃ, E\|a\|) = shift(U X, E a + E\|a\|); mean shift 1, not max 2 | holds | none |
| 0.22(b) two points | τ = 0; τ = 1/2 with X = (0, 2) | 2fid = (1 − τ)τ²D² + τ(1 − τ)²D² = τ(1 − τ)D²; 1/2 = ((1/2)·1 + (1/2)·1)/2 | holds | none |
| 0.23(a)–(c) | W = 1 in the planned section; sorting plus submodularity; the soft-thresholding pair | (i) is (gap) with e = L(Z); meet (1/2, −1/2) and join (1/2, 1/2) minimise G_X and G_X′ | holds | none |
| planned CATZeroSpaces section (penalised barycentres) | K = ℝ, L = 0, weights (1/2, 1/2), x = (0, 2); W = 0; d(b, b′) = 0 | G(1) = 1/2; 1/2 + (y − 1)²/2 = (y² + (y − 2)²)/4 for all y; (ii) reads 0 ≤ 0; Reshetnyak at (b, b′, x′ᵢ, xᵢ) gives ½·2·d(b, b′)d(xᵢ, x′ᵢ) | holds | none |
| planned GraphConnectivityAndFlows section (monotone minimisers) | direct proof in a cancellative ordered monoid; L = Θ = {0 < 1}, f = (x − θ)² and −(x − θ)² | p + q ≤ x + q ≤ x + y ≤ p + q forces x = p; 0 ≤ 2; 0 > −2 with minimisers 1 at θ = 0 and 0 at θ = 1 | holds; the library lemma applies with s = L × {0}, t = L × {1} | none |
| 1.1 clubs, guards | "I is empty"; "x constant" on {1, 2} split at 1 | closed under pullback and splitting; (0, 1) constant on each piece, not on I | holds | none |
| 2.3 three-point weights | w = (ε, 1 − ε, 0) with ε tiny; two(1) | res ε = 0, so E_w(f) = f(2); E_two(1)(f) = f(2) | holds | none |
| 2.4 losses | identity automorphism, a > 0 with min removed | owe(X, X, a) = a·m ≠ 0 at X = 0 | min(a, 0) needed | none |
| 2.6 box stock, proximal point | weight 1, inputs c(0), Y = c(3); inputs c(3) | 1/2 ≤ 9/2; 0 → 2 | holds; box hypothesis needed | none |
| 3.8 mass floors (touched by C02) | δ < 0; grain with no cell; s = {0, 1}; a = 0 | δ·(≥ 0) ≤ 0 ≤ sum of terms ≥ 0; h = 0 outside (lo, hi]; over = D(U, U′); D(X₁, ⊤) = 0 | holds for either sign | C02 (Locators sentence only) |
| 3.9, 3.10 | b′ = 0; mesh(−b, b, 1/v(G)) | mesh (a, b, min(2b, 1/(2v(G))), 1/v(G)) from ExtractionOfGaussianFlags §3.10(d); res_g(±ε) = 0 | holds | none |
| 4.11(b) free bars on products (touched by C04) | (ℤ/p³)²; ℤ/p ⊕ ℤ/p² with (B, m) = (3, 1), (1, 3), (3/2, 2) | 2(3 − t); dim ρ_t = 3, 1, 0; (3/2 − t)⁺·2 = 3, 1, 0 | statement holds; the Check omits (3/2, 2) | C04 |
| 4.12(a) pocket scales | v(G) ≥ √(log H); log H = exp(v(G)) | v(G)³ ≥ (log H)^(3/2) > log H; exp(v) > vⁿ for all standard n; ≺ read from HyperfiniteLengthCategoriesPartII §1.1(a) | holds | none |
| 5.13 tunes, portals | unit 2, x = res 4, y = res 2; identity portal with unit 1, total 1, one-point idx, L = G | val(x/2) = 2 = val y, 4 − 2 not tiny; obs = (G, 1) = ⊤ by HyperfiniteLengthCategoriesPartIII §1.1(a) | holds | none |
| 5.14 | injective and surjective cases | both F and f injective (surjective) in the library, as stated | holds | none |
| 5.16(d) | a = 3, b = 1, c = 2; a = 1, b = 3, c = 2 | 1 ≤ 2 + 0; max(a − c, 0) = 0 while \|a − c\| = 1 | holds | none |
| 6.17 the rendering contract | outcome failing PricePage | the library's statement is ∃ o, ∀ p : PricePage, Anchorage(o.factory p): conditional, as stated | holds as a statement; status as filed | none |
| 6.18 albums | mass against RestrictionSpacesOfStationsPartIII §§2.10, 2.11(a) | mass(U) = dim restrict(U, 1); good-cut clause (5): dim restrict(U, x) = mass(U)·res x | holds | none |

**Library declarations opened at the pins.** Mathlib: `le_of_forall_pos_le_add`, the additive form of `le_of_forall_one_lt_le_mul` (Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean; linear dense order, additive monoid, `ExistsAddOfLE`); `Convexity.StdSimplex` (Mathlib/Geometry/Convex/ConvexSpace/Defs.lean; finitely supported weights ≥ 0 of total 1); `IsometryEquiv.toRealLinearIsometryEquivOfMapZero` (Mathlib/Analysis/Normed/Affine/MazurUlam.lean). Tau Ceti: `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf` (hypotheses: a preorder with addition monotone and order-reflecting on both sides; neither a ∈ s nor b ∈ t assumed) and `TauCeti.IsSubmodular.isSublattice_minimizers` (TauCeti/Order/Lattice/Submodular.lean); `TauCeti.moreauYosidaResolvent` (TauCeti/Analysis/GradientFlow/MoreauYosida/Basic.lean; extended distances and values, as the README says); `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` and `TauCeti.PenalizedConvex.subsingleton_moreauYosidaResolvent` (TauCeti/Analysis/GradientFlow/MoreauYosida/Convex.lean). All exist as cited.

**Supplier citations resolved.** HyperfiniteLengthCategories and its Parts II–VI are accepted designs among the board's packages and precede this roadmap in the merge order; every cited section id exists there (48 ids), and I read the clauses the routes lean on: HyperfiniteLengthCategories §4.13(b); PartII §§1.1(a), 1.2(a)–(b), 5.14(d); PartIII §1.1(a); PartV §§1.1(c), 2.5(c), 2.7(a), 2.8(b), 3.11(a), (c), 3.12(a)–(b), 3.13(a)–(c), 3.14(a), (c); PartVI §§0.17–0.20 in full, 1.1 with (R), 1.2(a), 1.3(a), (c), (d), 2.5(a)–(f), 2.6(e), 3.9(a)–(c). ExtractionOfGaussianFlags §§2.6, 2.9(b), 3.10(a)–(d), RestrictionSpacesOfStations §§1.7(d), 2.8(a)–(e), 2.9, RestrictionSpacesOfStationsPartII §§1.4(a)–(b), 2.7, 3.13(c), 3.16(a), 5.19(b), RestrictionSpacesOfStationsPartIII §§2.7, 2.9(b), (d), 2.10, 2.11(a) and GlobalAndLocalRegisters §4.12(d), (f) were read at their open heads and state what is used. CATZeroSpaces §§3.2 and 3.4, GraphConnectivityAndFlows §4.1 and FirstOrderOptimization §3.2 are on main and say what the comparisons say of them. The seven citations that the automatic resolution could not place are the six parts of HyperfiniteLengthCategories (board packages, not yet pull requests) and the planned section of GraphConnectivityAndFlows: none is a defect.

**The two planned supplier sections.** Both suppliers are on main. CATZeroSpaces Layer 3 ("convex sets, minimizers, projections and barycentres") ends with 3.4 and GraphConnectivityAndFlows Layer 4 ("the structure of minimum cuts") with 4.4; neither README uses 3.5 or 4.5 as a section id, and no open head adds one. Each statement is general (any linearly ordered field, pseudometric with CAT(0) points, convex penalty, finite weights; any lattice, preordered parameter set, ordered cancellative commutative monoid), belongs to its layer's subject, and is stated by no roadmap, by Mathlib or by Tau Ceti (searched by object: monotone minimisers, increasing differences, penalised barycentres, resolvents with values in a field; the real-valued statements CATZeroSpaces §§3.2, 3.4 and the Tau Ceti resolvent lemmas are compared, not restated). The README lists each under its supplier as a section it adds. The first rests on the section of CATZeroSpaces Layer 1 that HyperfiniteLengthCategoriesPartVI plans (its plan gives it the id 1.5), a roadmap earlier in the order.

**Duplication audit.** Clubs, guards, guarded spaces, mass floors, box stock, pocket scales, solvent chassis, anchorages, portals, renders, asks, outcomes, albums: no other roadmap on main, open pull request or board package defines them (the word "tariff" recurs, N03; "club(p)" of InterpolationAtRetainedPlacesPartIV §5.23 is a different object, as the Conventions say). No open pull request changes this roadmap or drops an id it cites.

Overlap check: read ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII (the open list by vocabulary; the other two lists are empty); nothing shared: grids, good cuts, totality, boundedness and mesh sales are RestrictionSpacesOfStationsPartIII's and cited here, cells and meshes ExtractionOfGaussianFlags's and cited here.

**Completeness.** Every section has a status, Locators, a *Needs:* line and an entry in its layer's Dependencies; I compared each route with its Dependencies entry and found no section used and not listed. The organisation is the roadmap's own: the layers gather files of the library from six of its folders in the order the dependencies of the statements give, and the manuscript's definitions appear only as comparisons, out of its order (3.63–3.64 in the last layer, 3.69–3.71 in Layer 4).

**Headline theorems.** From the Summary: best points in a pair-law cone (0.21(c)), the proximal point (2.6(c)), box stock of views (3.10(c)); the rendering contract (6.17) is a stated hypothesis. A design has no `Suggested.lean`; the Conventions plan the Layer 0 headlines for it and name the carriers that make Layers 1–6 unstatable at the pins, which agrees with the pins (neither library has length categories, arenas or legality).

Downstream use: the rendering contract (6.17; named by every consumer), 9 clauses: plates not plain → RestrictionSpacesOfStationsPartII §§1.4(b), 2.7; scope → 5.15(a); ask → 5.16(a); pocket scale → 4.12(a); outcome → 5.16(b); out of kit parts → 5.15(a); PricePage → RestrictionSpacesOfStationsPartII §3.13(c); factory of an outcome → 5.16(c); anchorage → 4.12(c).

Downstream use: stations (4.12(c); used by Parts II, IV, VIII and InternalWeakCurvesPartII), 5 clauses: factory → RestrictionSpacesOfStationsPartII §3.16(a); solvent chassis → 4.12(b) with HyperfiniteLengthCategoriesPartV §§2.5(c), 3.11(a), 3.12, 3.14 and RestrictionSpacesOfStationsPartII §1.4(a); pocket scale → 4.12(a); grid action → RestrictionSpacesOfStationsPartIII §2.7; box stock of views → 3.10(c).

Downstream use: existence of the proximal point (2.6(c)), 6 clauses: arena and points → HyperfiniteLengthCategoriesPartVI §1.1; box stock → 2.6(a) with HyperfiniteLengthCategoriesPartV §3.13; loss → 2.4; weights → 2.3; best → 2.5(b); stable update → 2.5(c).

Filed text: 18 sections compared (and the additions A1, A2 of its §5); departures: none. Sections 1–18 of board issue 42327 are 1.1–6.18 with every clause letter, hypothesis and status; the renamings (a, b, c to 1, 2, 3; d to δ and ε; t to σ; res to resX; slice to proj) are listed in the Conventions; A1, filed at CATZeroSpaces §3.4, is planned as the next section of that layer, and A2 as a section of GraphConnectivityAndFlows Layer 4; §17 keeps its filed status (a hypothesis here, proved outside this roadmap, its term named). The design adds Layer 0, the Checks and the Summary; all were reviewed above.

Source independence: 13 passages compared with 2 sources (7 of OAI26BSD at the locators above, 6 docstrings of the formal library against the definitions of 0.19, 2.4, 3.9, 4.12, 5.13, 6.18), none shared beyond lists of hypotheses of three or four words; largest share OAI26lib, 23 of about 40 locators; contents compared with OAI26lib (a file tree, no table of contents: the layers do not follow its folders) and with §§3.6–3.7 of OAI26BSD: independent.

Research link: The roadmap states the vocabulary and one hypothesis of the arrangement theorem that the OpenAI Math Release manuscript on the Birch and Swinnerton-Dyer conjecture (OpenAI, 2026) and its formal library use for zeros and ranks of elliptic L-functions; its minimisation layer is the ordered-field form of barycentres and resolvents in CAT(0) spaces. Rests on the README and OAI26BSD §§3.6–3.7.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics and of fit for Layers 1–6, carried by openai/math (unrefereed, files read at commit 25d68c0). Field: mathematics. Layer 0 reads the same development's statements over an ordered field, proved here in full. No author of a source matches the pull request's author.

## Not verifiable

- The proof of the rendering contract beyond its last step: Desk/Premium.lean derives it from a declaration of Low/Final.lean, which I did not open; the README gives no route and carries the filed status.
- The statements of 3.7, 3.8, 4.11, 4.12, 5.15 and 6.17 were outside the seeded sample; I matched their declaration names and the main structures in the library's files, not every clause.
- The sections of the suppliers were checked as designs and open heads stand today; the HyperfiniteLengthCategories family has no pull request yet, so its ids are those of its accepted designs.
- Nothing was elaborated: there is no Lean file at the design stage.

## Source issues

- none

## For the human reviewers

- **Scope.** Layer 0 (0.19–0.23) and the two planned supplier sections are stated for an arbitrary ordered field and are in neither development in that generality; the library proves them over residue fields with three weights (Flags/Tariff.lean). Decision 1 was applied to them as the same statements.
- **Licence.** Both sources are machine-written and unrefereed, from openai/math at commit 25d68c0 under Apache-2.0 (sources.toml, both entries); the library files carry no copyright line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5bd35a4aa7fc74af1a32b3ba695ac3db03ea10a7", "job": "REV-DESIGN-RestrictionToSynchronizedIntervals", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x74"} -->
