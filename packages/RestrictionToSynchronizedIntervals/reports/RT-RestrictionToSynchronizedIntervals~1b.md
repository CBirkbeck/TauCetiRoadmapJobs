<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47424#issuecomment-8111137168 -->
Red team round 1 pass b (claude) of f59a6b0

Verdict: accepted

**Source independence:** 13 passages compared with 2 sources (OAI26BSD at its seven groups of locators; OAI26lib in six of the ten files opened), none shared beyond a five-word technical phrase ("a nonnegative linear combination of", 2.4 against OAI26BSD line 3643); largest share OAI26lib, 23 of 37 locators; contents compared with OAI26lib (a file tree, no table of contents) and with OAI26BSD §§3.6–3.7: independent (the manuscript has the ray certificate, Definitions 3.63–3.64, before rewards and paths, the roadmap has albums last; the order of Layers 0–6 is forced by the needs of 1.2, 2.4–2.6, 3.10, 4.12, 5.15, 5.16 and 6.17).

**Research link:** the roadmap states the vocabulary (stations, portals, renders) and one hypothesis, the rendering contract, of the arrangement theorem that OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, uses for zeros and rank of elliptic L-functions; README Summary, OAI26BSD Theorem 3.75 and OAI26lib Desk/Luxury.lean, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets published mathematics, personal mathematics and importance for the unrefereed OAI26lib (openai/math), which carries the four headlines (Flags/Tariff, Flags/Prox, Flags/ViewCompact, Desk/Luxury; three opened); Layer 0 restates them over an ordered field. Field: mathematics. No source author is the pull request's author. Layer 0 is statable on Mathlib alone.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Four small corrections and three format notes, none blocking. Every line of `README.md`, `Suggested.lean`, the two supplier units and the filed text was read; the statements and Checks of Layer 0 and of both supplier units were recomputed; the manuscript's fourteen locators were opened; ten files of the formal library were opened and compared with the sections that restate them.

Source independence: 13 passages compared with 2 sources (OAI26BSD at its seven groups of locators; OAI26lib in six of the ten files opened), none shared beyond a five-word technical phrase ("a nonnegative linear combination of", 2.4 against OAI26BSD line 3643); largest share OAI26lib, 23 of 37 locators; contents compared with OAI26lib (a file tree, no table of contents) and with OAI26BSD §§3.6–3.7: independent (the manuscript has the ray certificate, Definitions 3.63–3.64, before rewards and paths, the roadmap has albums last; the order of Layers 0–6 is forced by the needs of 1.2, 2.4–2.6, 3.10, 4.12, 5.15, 5.16 and 6.17).

Research link: the roadmap states the vocabulary (stations, portals, renders) and one hypothesis, the rendering contract, of the arrangement theorem that OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, uses for zeros and rank of elliptic L-functions; README Summary, OAI26BSD Theorem 3.75 and OAI26lib Desk/Luxury.lean, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets published mathematics, personal mathematics and importance for the unrefereed OAI26lib (openai/math), which carries the four headlines (Flags/Tariff, Flags/Prox, Flags/ViewCompact, Desk/Luxury; three opened); Layer 0 restates them over an ordered field. Field: mathematics. No source author is the pull request's author. Layer 0 is statable on Mathlib alone.

## Small corrections

## C01 — `PairLawCone.IsStableUpdate.norm_le` follows in one step from two fields of the structure it assumes, so as an acceptance test it asks for nothing

In `Suggested.lean` (the last theorem), `C.norm (U X)` is by definition `C.dist (U X) C.zero`. The field `dist_le` of `IsStableUpdate` at `X' = fun _ => C.zero` reads `C.dist (U X) (U fun _ => C.zero) ≤ ∑ i, w i * C.dist (X i) C.zero`, and the field `map_zero` rewrites `U fun _ => C.zero` to `C.zero`; the right side is `∑ i, w i * C.norm (X i)` by unfolding. The hypothesis `hw` is not used. This is the README's own route ("norm U X = d(U X, U 0)", 0.22, route of (a), last clause). Delete the declaration from `Suggested.lean`; the README keeps the clause in 0.22(a). The module docstring's last clause on stable updates ("and does not increase norms beyond their weighted mean") and the words "and norm laws" in the Conventions bullet "Formal statements" go with it.

## C02 — The unit added to CATZeroSpaces as §3.5 rests, for its second statement, on a section of CATZeroSpaces Layer 1 that no text has written yet

A reader of CATZeroSpaces who follows the needs line of the new §3.5 ("Layer 1 (its section on metrics with values in an ordered field, clause (ii))") finds Layer 1 ending at 1.3 on main, with Reshetnyak's inequality for real distances only. The section meant is planned in the accepted design of HyperfiniteLengthCategoriesPartVI (its supplier contract for CATZeroSpaces, clauses (i)–(iii)), which has no package and no unit yet; I checked that its clause (ii), at (x₁, x₂, x₃, x₄) = (b′, b, xᵢ, x′ᵢ), is exactly the bound the route of §3.5 uses, so the mathematics is right once that section exists. The merge order puts that roadmap before this one, so the order of arrival is right too. What remains is the pointer: when the unit is applied, the needs line and the route should cite that section by the id it received, in the form the layer's other needs lines use ("1.3 (Reshetnyak), 3.2"), and the README's contract entry for CATZeroSpaces (the third bullet under "From TauCetiRoadmap.CATZeroSpaces") likewise. The first statement of §3.5 does not depend on it.

## C03 — The comparison of 2.5 names VerticalFluxReductionPartII without the section, while that roadmap's design says this one names its 4.12

The filed text, "Known sources" (board issue 42327), lists "VerticalFluxReductionPartII §12" among the roadmaps cited, and the design of VerticalFluxReductionPartII says in its list of consumers that this roadmap "names 4.12"; the last sentence of the Comparison of 2.5 names the roadmap and the section it plans to add to GraphConnectivityAndFlows, and no section of it. The mathematics of the sentence is right (I recomputed it: with f(a, θ) = θ·μ(a) − w(a) and the scalars ordered downwards, the first clause of §4.5 gives that a ⊓ b maximises w − θ·μ at the larger tilt and a ⊔ b at the smaller, the error-free case of that roadmap's clause on two tilts). It would read "VerticalFluxReductionPartII §4.12" where the sentence says "that VerticalFluxReductionPartII plans to add", if the direction check accepts a comparison of a later roadmap by id; if it does not, the two texts agree once that roadmap's consumer line drops "4.12".

## C04 — Both this package and the design of VerticalFluxReductionPartII give their addition to GraphConnectivityAndFlows the id 4.5

Layer 4 of GraphConnectivityAndFlows ends at 4.4 on main; this package's unit is "4.5 Monotone minimizers", and the accepted design of VerticalFluxReductionPartII cites "GraphConnectivityAndFlows §4.5" for its section on tilted maximisers (its 4.12, its Dependencies and its contract). The second to merge renumbers its addition and its citations.

## Format notes

## N01 — On the needs line of 0.23 the two added sections are cited by layer and in words, while the statement of 0.23, the Dependencies of Layer 0, Scope and the contracts say §3.5 and §4.5

Once the units are in the suppliers, the line reads "CATZeroSpaces §3.5; GraphConnectivityAndFlows §4.5".

## N02 — The Dependencies of Layer 1 list, for 1.1, HyperfiniteLengthCategoriesPartII §1.2 only, while 1.1(b), (c) and the route of (c) use R_g, val and res

Those are HyperfiniteLengthCategoriesPartII §2.6, as the Conventions say ("The universe and scales"); add it to that line.

## N03 — The unit for CATZeroSpaces writes its two "Prove" statements as list items, and the unit for GraphConnectivityAndFlows puts its needs line after the Checks

The sections they follow (CATZeroSpaces 3.2 and 3.4; GraphConnectivityAndFlows 4.1 and 4.4) write "Prove `name`: …" as paragraphs and put `*Needs:*` before `**Checks.**`.

## Questions for the author

- 3.9(a) defines a token mint by "every family over the one-point probe is rich" with maps get(i) not assumed onto, where HyperfiniteLengthCategoriesPartV §3.13(a) (its design) defines it as a token rack, with surjections, that lifts rich families. The route derives surjectivity "by lifting one-point families". Is "every family over the one-point probe" every family of elements of the α_i along an internal map from the one-point probe, so that the two definitions agree? I could not open RC/Rich/TupleMint.lean (network errors on that file) to read the library's form.

## Verified sound

**Counts.** Declarations read: 23 of 23 in `Suggested.lean`, 2 of 2 in the Lean of the CATZeroSpaces unit. Targets read: 23 sections (0.19–0.23, 1.1–6.18) and 2 supplier units. Locators verified: 14 of 14 into OAI26BSD (numbers, titles and printed pages, read from the running heads); 10 of 31 files of OAI26lib opened (Desk/Luxury, Desk/Premium, Desk/Album, Low/Result, Rectangle/Port, Flags/Tariff, Flags/Prox, Flags/Loss, Flags/Extract, Rich/Box). Checks tested: 38 recomputed (all of Layers 0, 2, 4, 5, 6, of 1.1, 3.7, 3.8, and of both units), none false, none vacuous. Sibling citations checked: every section id cited exists at the cited roadmap's current text (table below); library declarations checked at the pins: 9 of 9.

**Dependency check.** Output: `depcheck: 166 roadmaps, 949 edges, 0 problem(s)`. No UPWARD or CYCLE line.

**Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 6b5bb27)` and `sections: 0 finding(s) against b5fa11bdffc5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

**What the pull request changes.** Only the package folder (README, Suggested.lean, metadata, additions.json, three files under additions/, one report). No machine path, no pull-request number, no `lemma`, no `set_option`, no sorry'd data, no `True` placeholder in the README, the Lean file or the units.

**Headline theorems.** (1) Best points of a tariff: gap, uniqueness, trace, contraction, order (0.21(c)): stated (five theorems). (2) The proximal point (2.6(c)); (3) box stock of views (3.10(c)); (4) the rendering contract (6.17): each named in the module docstring as not statable, with the missing carriers (arenas, residue fields, legality, length categories, flags, plates, factories). I confirm that neither pinned library has those carriers (no `PairLawCone`, arena, length category or plate in Mathlib or Tau Ceti at the pins) and that nothing stands in for them. `isStableUpdate_of_isBest`, `shift_eq` and `owe_le` are not one-step (the first needs the best point (0, 0) and uniqueness, the other two the route of 0.22(a)); `norm_le` is (C01).

**Library declarations at the pins.** `le_of_forall_pos_le_add` (the additive form of `le_of_forall_one_lt_le_mul`, Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean: linear dense order, monoid, `ExistsAddOfLE`, `AddLeftReflectLT`); `Convexity.StdSimplex` (Mathlib/Geometry/Convex/ConvexSpace/Defs.lean: finitely supported weights, nonnegative, of total 1); `IsometryEquiv.toRealLinearIsometryEquivOfMapZero` (Mathlib/Analysis/Normed/Affine/MazurUlam.lean); `TauCeti.IsSubmodular` (`[Add K] [LE K] [Lattice L]`, f(a ⊔ b) + f(a ⊓ b) ≤ f a + f b), `TauCeti.IsSubmodular.isMinOn_sup_inf` and `TauCeti.IsSubmodular.isSublattice_minimizers` (a preorder with addition monotone and order-reflecting on both sides; an ordered cancellative commutative monoid is one), all in TauCeti/Order/Lattice/Submodular.lean; `TauCeti.moreauYosidaResolvent` (MoreauYosida/Basic.lean), `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` and `TauCeti.PenalizedConvex.subsingleton_moreauYosidaResolvent` (MoreauYosida/Convex.lean; the inequality at m = 0 and τ = 1 is (gap) for one input).

**Ownership.** Searched the roadmaps on main, the open heads and the board's packages for the objects, not the names: no roadmap states monotone minimisers of a parametrised submodular function (no "Topkis", "increasing differences"; "monotone minimizers" occurs only for minimal surfaces), penalised barycentres over an ordered field, or pair-law cones; `PairLawCone` and `JointLaw` are declared in no other `Suggested.lean`. The README gives the pair-law cone to HyperfiniteLengthCategoriesPartVI (§0.17) and restates it in its own namespace; I compared the two structures with that design's 0.17 clause by clause ((i): `ae_of_forall`, `ae_mp`; (ii): `rep_left`, `rep_right`, `rep_const`, `rep_inf`, `rep_sup`, `rep_add`, `rep_smul` with max(t, 0), `le_iff`; (iii): `integral_pair`, `integral_one`, `integral_add`, `integral_mul`, `integral_mono`, `ae_eq_of_le`; (J), (A), (S), (O); the seven derived operations): they agree.

**The adversarial pass: `Suggested.lean`.** Context of every declaration after `namespace PairLawCone`: `{K} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {P} [Lattice P] [Add P] [SMul K P]`; each theorem carries `C`, `hw : IsWeights w` and, where a tariff occurs, `hrate`. Model used below: M₂ = K² with weights (1/2, 1/2) (m = 1); M₁ = K with weight 1.

| declaration | instances tried | values on each side | result |
| --- | --- | --- | --- |
| `JointLaw` | M₁, joint law "evaluate at (x, y)"; untruncated action at t = −1, Z = 1 | `rep_smul`: max(−1, 0)·1 = 0 against −1 | the truncated action is the one that satisfies it |
| `PairLawCone` | M₁; the empty model (m = 0) | √(−1) = 0 forced by `sq_sqrt`; m = 0 gives one point | as README Conventions |
| `seg` | t = 2, X = 0, Y = 1 in M₁ | τ = 1, value 1 (unclamped: 2) | clamped, as HyperfiniteLengthCategoriesPartVI §0.17 |
| `IsWeights` | ι empty; (1, 1) | sum 0 ≠ 1; sum 2 ≠ 1 | both excluded |
| `zero`, `tr`, `shift` | M₂, X = (1, −1) | tr X = 0; tr shift(X, 1) = 1 = tr X + 1·m | agree with 0.18(c) there |
| `dist` | M₂, (1, −1) and (1, 0) | d² = 1/2 | as in the Check of 0.21 |
| `norm` | M₁, shift(0, 1) | norm² = 1 = m | as in the Check of 0.19 |
| `owe` | M₁, X = Y, a = 1 and a = −1 | 1·m and 0 | max(a, 0)·m |
| `fid` | M₁, w = (1/3, 1/3, 1/3), X = (0, 0, 3) | fid(1) = 1, fid(0) = 3/2 | squared distances (mean, not median) |
| `IsTariff` | zero tariff; "L(X) = c" for L = \|x₁ − x₂\|/4 on M₂ | all five fields hold (inf_sup at (1, 0), (0, 1): 0 + 0 ≤ 1/2) | a real class; the relation "c = 1" fails `zero` |
| `IsBest` | L as above, w = δ₁, X₁ = (1, −1) | Y = (1/2, −1/2), c = 1/4, objective 3/8 against 1/2 at X₁ and at 0 | determined |
| `IsStableUpdate` | weighted mean on M₁; the map "max" | max: tr max(0, 2) = 2 ≠ 1 | wrong model excluded by `tr_eq` |
| `IsBest.gap` | the instance above, Z = 0, e = 0 | 3/8 + 1/8 ≤ 0 + 1/2 | true (equality) |
| `IsBest.unique` | two bests in the instance | gap and bestness give D²/2 ≤ 0 | true |
| `IsBest.tr_eq` | instance: tr Y = 0 = tr X₁; unnormalised (1, 1) on (0, 2) in M₁ | 1 against 2 | true with `hw`; false without Σ = 1 |
| `IsBest.dist_le` | M₁, w = (1/2, 1/4, 1/4), X = (0, 4, 8), X′ = (0, 4, 12), zero tariff | d(3, 4) = 1 ≤ (1/4)·4 | true (equality) |
| `IsBest.le_of_forall_le` | instance with X′₁ = (1, 0) | Y = (1/2, −1/2) ≤ Y′ = (1/2, 1/2) | true |
| `isStableUpdate_of_isBest` | zero tariff on M₁ | U = weighted mean: U(0) = 0, traces, monotone, 1-Lipschitz in the mean | true |
| `IsStableUpdate.shift_eq` | mean on M₁, a = (0, 2), w = (1/2, 1/2) | shift by 1 (not by max = 2) | true |
| `IsStableUpdate.owe_le` | mean on M₁, X = (0, 2), Y = (1, 1), a = 0, w = (1/2, 1/2) | owe(1, 1, 0) = 0 ≤ (0 + 1)/2 | true |
| `IsStableUpdate.norm_le` | mean on M₁, X = (1, −1) | 0 ≤ 1 | true; one step from the fields (C01) |
| CATZeroSpaces unit, `penalisedBarycentre_gap` | ℝ, L = 0, w = (1/2, 1/2), x = (0, 2); W = 0 | 1/2 + (y − 1)²/2 = (y² + (y − 2)²)/4 for all y; W = 0: minimality | true |
| CATZeroSpaces unit, `penalisedBarycentre_dist_le` | ℝ, w = (1, 1), x = (0, 2), x′ = (0, 4); d(b, b′) = 0 | 2·1 ≤ 0 + 2; 0 ≤ Σ | true |

**The adversarial pass: README targets.**

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 0.19(a) segment characterisation | route; M₁: X = 0, Y = 2, t = 1/2, Z = −1 | (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = 0; d(Y, Z) = 3 > 1 | true; both bounds needed |
| 0.19(a) Pythagoras, chain | weights (1, 2), X = (1, 0), Y = (0, 3); triples (0, 1, 2), (0, 2, 1) | 18 + 1 = 19 = 1 + 18; 2 ≤ 4; 5 > 1 | true; order needed |
| 0.19(b) embeddings | reflection in n = (1, 1, −2); shift by 1; x ↦ (x, x) | R(0, 0, 1) = (2/3, 2/3, −1/3) ≱ 0; norm(f 0)² = m; distances and m = 1 kept | each hypothesis needed; route rechecked step by step (action, sums, joins, order, right inverse) |
| 0.20(a) | f = φ(x₁ − x₂), φ = 1 on 0 < \|u\| ≤ 1 | f(clip((3, 0), 1)) = 1 > 0 = f((3, 0)) | submodularity needed; clip clause holds for every a, also a < 0 |
| 0.20(b) | owe(i, a) at i = id | max(min(a, 0), 0)·m = 0 | zero loss; shift, segment and sorting rules cover invariance, convexity, submodularity |
| 0.21(a) | constant family; δ_j | d(Y, Z)²/2 | true (uses Σ w = 1) |
| 0.21(b) | "L(X) = c"; "c = 0" | five clauses hold | true |
| 0.21(c) seven clauses | the lemma at t = (a − b)/(a − b + \|k\| + 1); the instances of the Lean table; (trace) at a = ±1 | \|k\|t < a − b; 0 ≤ ±(tr Y − E tr X) | true; each uses w ≥ 0, and (trace) uses Σ w = 1 |
| 0.22(a) | general a through a + \|a\| ≥ 0; boxes; owe through Z₀ | d(shift(U X, E a), U X″)² = d² − (E a)²m ≤ 0 | true |
| 0.22(b) | τ = 0; τ = 1/2, X = (0, 2) | fid = 0; fid = 1/2 = τ(1 − τ)D²/2 | true |
| 0.23(a)–(c) | the soft-thresholding instance; W = 1 | meet (1/2, −1/2) and join (1/2, 1/2) minimise G_X and G_X′ | true; hypotheses of both units met |
| 1.1 | "I is empty"; "x is constant" on {1, 2} | club; not a club (fails splitting) | Checks true |
| 1.2 | m(V) = 0 | one point | as HyperfiniteLengthCategoriesPartVI §2.5(f) |
| 2.3 | w = (ε, 1 − ε, 0), ε tiny; two(1) | E_w f = f(2) exactly, avg differs by a tiny amount; f(2) | true; strictness from Σ res(w.p) = 1 |
| 2.4 | owe(i(X), X, a), a > 0, i = id | a·m ≠ 0 at X = 0 | min(a, 0) is the right clause; matches the library's `owe` |
| 2.5 | the comparison with the two units (C03) | recomputed | true |
| 2.6 | weight 1: X_p = c(0), Y = c(3); X_p = c(3) | 1/2 ≤ 9/2; fid rises 0 → 2 | box hypothesis needed; box stock as in Rich/Box.lean |
| 3.7 | D(⊥, ⊤); s = {0, 1} | 0 with ⊥ ≠ ⊤; cuts ⊤, u(1), ⊥ | true |
| 3.8(a)–(c) | one cell of mass 1; a = 1/2, b = 1; a = 0; δ < 0; no cell | equality; (1/2)D ≤ D; 0 ≤ over; holds trivially | true; matches Flags/Extract.lean |
| 3.9, 3.10 | mesh(−b′, b′, 1/v(G)) | mesh (−b′, b′, min(2b′, 1/(2v(G))), 1/v(G)), as ExtractionOfGaussianFlags §3.10(d) | consistent |
| 4.11 | (ℤ/p³)²; ℤ/p ⊕ ℤ/p² | dim ρ_t = 2(3 − t); dim ρ_1 = 1 against 2 and 0; (3/2, 2) gives 3, 1, 0 | true as worded (B natural) |
| 4.12 | v(G) = √(log H); log H = exp(v(G)) | v(G)³ > log H; exceeds every standard power | true; matches Rectangle/Port.lean |
| 5.13 | unit = 2, x = res 4, y = res 2 | Span holds, Fix fails (2 is not tiny) | true; ⊤ = (G, 1), so the identity portal of the Examples has obs = ⊤ |
| 5.14 | — | routes read against 5.13(d) | no instance computed (see Not verifiable) |
| 5.15 | L = G | drop(L) = p; fitting involves u, the kit and the field only (RestrictionSpacesOfStations §1.7(d)) | true |
| 5.16 | (3, 1, 2) and (1, 3, 2) | 1 ≤ 2 + 0; one-sided 0 against \|·\| = 1 | true; Ask, Outcome, factory, meshSale field by field as Low/Result.lean |
| 6.17 | the library's `Luxury` and its term | ∀ ask at a pocket scale ∃ outcome ∀ proof of PricePage, Anchorage(factory) | the README's statement is that proposition |
| 6.18 | clause (5) of a good cut | dim restrict(U, x) = mass(U)·res x; at x = 1 the definition of mass | Check true; matches Desk/Album.lean |
| GraphConnectivityAndFlows unit 4.5 | (x − θ)² and −(x − θ)² on {0 < 1}²; f = 0; the three cases of submodularity of F on L × {0 < 1} | 0 ≤ 2; 0 > −2; 1 ≰ 0; the mixed case is the hypothesis with a, b exchanged | true; uniqueness needed; the tilt formula (θ′ − θ)(μ(a ⊔ b) − μ(b)) recomputed |
| CATZeroSpaces unit 3.5 | t = min(ε/(k + 1), 1/2); midpoint constant | k·t ≤ ε; G_x is midpoint W/2-strongly convex in the sense of 3.2 (c/4 = W/8) | true; at K = ℝ, L = 0 it is 3.4 |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.19–0.23 | HyperfiniteLengthCategoriesPartVI §§0.17–0.20 | yes, in its accepted design | yes: joint calculus, 0.18(a)–(e), four-point estimate, CAT(0), sorting, shift identity, hinge bounds, each at the clause the routes name | a design; no package yet |
| 0.23 | CATZeroSpaces Layer 3 (the section this package adds, §3.5) | yes, the unit | yes | N01 |
| 0.23 | GraphConnectivityAndFlows Layer 4 (the section this package adds, §4.5) | yes, the unit | yes | N01, C04 |
| 1.1, 1.2 | HyperfiniteLengthCategories §§3.8, 4.9, 4.13; HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartV §§2.5, 2.7, 2.8, 3.11, 3.12; HyperfiniteLengthCategoriesPartVI §§1.1, 1.2 | yes, designs | yes ((B) over testable types at §1.2(a); (R) at §1.1; rich spaces at §3.12(a)) | N02 |
| 2.3–2.6 | HyperfiniteLengthCategories §§2.4, 2.5, 4.11; HyperfiniteLengthCategoriesPartII §§1.1, 2.6; HyperfiniteLengthCategoriesPartV §§2.5, 2.7, 2.8, 3.11, 3.13; HyperfiniteLengthCategoriesPartVI §§1.1–1.3, 2.5, 2.6 | yes, designs | yes (retracts, images and minima of minted and stocked families at §3.13(a), (c); clip at §§2.5(e), 2.6(e)) | |
| 3.7–3.10 | HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartIII §§2.4, 2.8, 3.9, 3.12, 3.14; HyperfiniteLengthCategoriesPartIV §§1.1, 1.2, 1.4, 2.5–2.7, 4.12; HyperfiniteLengthCategoriesPartV §§3.11–3.14, 4.16; HyperfiniteLengthCategoriesPartVI §§1.3, 3.9 | yes, designs | yes (full stock at §3.14(c); projection at §3.9(a)–(c)) | |
| 3.8, 3.9, 3.10 | ExtractionOfGaussianFlags §3.10 | yes | yes: cells and masses (a), cross over cells (b), picks and rounding bounds (c), meshes (d) | |
| 4.11 | RestrictionSpacesOfStations §§2.8 and 2.9 | yes | yes: 2.8(b), (c), (e); Free(U, B, m) and the classical half | |
| 4.12 | RestrictionSpacesOfStationsPartII §§1.4 and 3.16; RestrictionSpacesOfStationsPartIII §2.7 | yes | yes: chassis (a); factories 3.16(a); grid actions 2.7(c) | |
| 5.13, 5.14 | HyperfiniteLengthCategoriesPartII §1.1; HyperfiniteLengthCategoriesPartIII §§1.1, 3.9–3.14, 4.15, 4.16 | yes, designs | yes (⊤ = (G, 1) at §1.1(a)) | |
| 5.15 | RestrictionSpacesOfStations §§1.7 and 2.8; RestrictionSpacesOfStationsPartII §§1.4, 2.7 and 5.19 | yes | yes: all 21 printed operations, tray, cost, permit, Y₂, Y, Lens occur in §2.7; proj(x, p) in §1.4(b); onDouble in §5.19(b) | |
| 5.16 | GlobalAndLocalRegisters §4.12; RestrictionSpacesOfStationsPartII §§1.1, 3.13 and 3.16; RestrictionSpacesOfStationsPartIII §§2.7, 2.9, 2.10 and 2.11 | yes | yes: (d), (f); wide; PricePage at 3.13(c); Pages; 2.7(a), (c); 2.9(b), (d); restrict and mass; GoodCut, Total, Bounded at 2.11(a)–(c) | |
| 6.17 | RestrictionSpacesOfStationsPartII §3.13 | yes | yes: PricePage, for plain plates | |
| 6.18 | ExtractionOfGaussianFlags §§2.6 and 2.9; RestrictionSpacesOfStationsPartIII §§2.10 and 2.11 | yes | yes: temperatures and lanes; concerts and books at 2.9(b); clause (5) of a good cut | |
| unit 3.5 (CATZeroSpaces) | CATZeroSpaces Layer 1, the section on metrics with values in an ordered field | not on main; planned in the design of HyperfiniteLengthCategoriesPartVI | the planned clause (ii) is the bound used | C02 |
| unit 4.5 (GraphConnectivityAndFlows) | GraphConnectivityAndFlows §4.1 | yes, on main | yes: `TauCeti.IsSubmodular`, the sublattice of minimizers | |

Comparisons only, each found: CATZeroSpaces §§3.2 and 3.4 (the variance inequality with constant c for midpoint c-strong convexity; the Lipschitz bound of barycentres); FirstOrderOptimization §3.2 (the proximal map); InterpolationAtRetainedPlacesPartIV §5.23 (club(p)); InterpolationAtRetainedPlacesPartIII §4.17; ExtractionOfGaussianFlagsPartII §5.19 (tariff).

**The supplier units as additions.** Each is general (every linearly ordered field, pseudometric with CAT(0) points, convex penalty and finite nonnegative weights; every lattice, preordered parameter set and ordered cancellative commutative monoid), belongs to its layer (after 3.4, barycentres; after 4.4, with the submodularity of 4.1), takes the next free id, carries no record line and no gap, and its derivation is written in its route. The signature of the CATZeroSpaces unit states its README text binder for binder.

Filed text: 18 sections and the additions A1 and A2 compared; departures: none (the renamings of Pin, δ, ε, σ, α, β, γ, lw, resX and proj are declared in the Conventions and change no statement; every status is as filed; C03 concerns a section number in a comparison).

## Not verifiable

- 21 of the 31 files of OAI26lib named in the Locators were not opened (RC/Rich/Club, Plots, Gates, Stock, TupleMint, Round; RC/Flags/Iso, GridCompact, ViewCompact; RC/Dynamo/Weights; RC/HX/Compact, RollPi, BarProduct; RC/NSA/Pocket; RC/Rectangle/Solvent; ER/Low/Tune, Portal, Frames, Twin, Render; ER/Rebase/Raw): the declaration names of 1.1, 1.2, 2.3, 3.7, 3.9, 3.10, 4.11, 5.13–5.15 were not checked against the files. The status "proved in the collection's Lean development" was confirmed where I read the term (Flags/Tariff, Flags/Prox, Flags/Loss, Flags/Extract, Low/Result, Rectangle/Port, Desk/Premium: no `sorry` or `axiom` in those files) and is as filed elsewhere. Nothing was built.
- The sections of HyperfiniteLengthCategories and its Parts II–VI are read in accepted designs; their statements may still move before those roadmaps have packages.
- The routes of 3.9(b) (status T2), 5.14 and 1.2(c) were read for consistency with the cited sections; no independent instance was computed for them.
- The filed text of §5 (board issue 42327) breaks off inside the addition A2; the unit for GraphConnectivityAndFlows was judged on its mathematics, not against the missing end of that paragraph.
- I ran no Lean; the elaborated types of the 23 declarations were read as the worker recorded them.

## Source issues

- none

## For the human reviewers

- **Licence.** `IsTariff`, `IsBest` and `IsStableUpdate` of `Suggested.lean` have the fields of `Tariff`, `Best` and `Stable` in openai/math, lean/OAI/NumberTheory/RankCircuits/Flags/Tariff.lean, under other names and over a general field; the filed text says the repository is Apache-2.0.
- **Not tested.** OAI26lib has the largest share of the locators; 21 of its 31 cited files were not opened, so wording was not compared with them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f59a6b011efa8ab8cd199766bc3561178ac926f6", "job": "RT-RestrictionToSynchronizedIntervals~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
