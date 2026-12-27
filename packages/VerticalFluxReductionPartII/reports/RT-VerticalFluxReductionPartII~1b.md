<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47426#issuecomment-8111109880 -->
Red team round 1 pass b (claude) of 839798b

Verdict: needs_changes

**Source independence:** 22 passages compared with 3 sources (16 manuscript locators, the three declarations of OAI26lib Flux/Target.lean, and 3 further prose passages: the route of 2.8, the comparison of 4.17 and the comparison of 5.19), none shared; largest share OAI26lib, 19 of 35 locators (one locator line per section; 16 manuscript locators); contents compared with OAI26TSF (its §§10.1, 12.1–12.2 and 18 against 2.8, 4.17, 5.19 and 1.3: four isolated comparisons, no run of sections mapped): independent. OAI26lib is a folder of Lean files with no table of contents; of its 47 files named here only Flux/Target.lean could be read, so the grouping of files into sections was not compared with the files.

**Research link:** The flux theorem, the prediction of heights and the band theorem are steps of the formal proofs of the OpenAI Math Release (OpenAI, 2026) towards finiteness of Tate–Shafarevich groups of abelian varieties and rank equal to order of vanishing for elliptic curves over ℚ; this rests on the README's Summary and on OAI26TSF Theorem 12.3, §§10.1 and 12.1–12.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics, and importance and fit: the headlines are carried by github.com/openai/math, folder lean/OAI (Flux/Target.lean read: Setup, Answer, Theorem), which is not refereed; no refereed source states them. The field is mathematics (hyperfinite length categories, lattice optimisation): that test passes on its own.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The definition of a setup cites SimultaneousArithmeticRealization §§1.1 and 1.2 for environments, stocks, scalars, signed cell tables and readiness, and no text of that roadmap exists

   A setup (1.2(b)) is a hypothesis of the flux theorem 1.3(b)(A), a headline, and five of its ingredients are taken from SimultaneousArithmeticRealization: the internal environment and stock (§1.1), scalars and signed cell tables (§1.2(a)) and Ready (§1.2(e)). The citation stands in 1.2(b) (line 106), in the closing clause of its *Needs:* line (line 108), in the Dependencies of Layer 1 (line 143), in Scope and ownership (line 656), in the supplier contracts (lines 722–724) and in the module docstring of `Suggested.lean` (lines 33–34). That roadmap is not on main, is not an open pull request, and is not in the merge order; on the board it has a filed target and no accepted design, so the section ids 1.1 and 1.2 are a guess at a layout nobody has written, and an implementer who follows the citation finds nothing. The dependency check cannot see the edge either, since the name is unknown to it.

   The objects themselves are stated today, at an open head that is earlier in the merge order: ObstructionToMixingPartII §0.23(d) defines a stock with dimension d and Fits(e, S), §0.24(a) tables, signed cell tables and scalars, and §0.24(e) activation(G, h) and Ready(tol, G); each of those sections says that it "belongs with" SimultaneousArithmeticRealization Layer 1 and is stated there because that roadmap's layers use it. Environments are ObstructionToMixing §0.28(a), as ObstructionToMixingPartII §0.23 cites them. ObstructionToMixingPartII §1.1, which 1.2(b) already cites for actions, is itself written over these sections.

   The smallest repair keeps the filed attribution and adds where the statements can be read: in 1.2(b) cite environments as ObstructionToMixing §0.28(a), stocks as ObstructionToMixingPartII §0.23(d), scalars and signed cell tables as ObstructionToMixingPartII §0.24(a) and Ready as ObstructionToMixingPartII §0.24(e), each "which belongs with SimultaneousArithmeticRealization Layer 1"; put `ObstructionToMixing §0.28` and `ObstructionToMixingPartII §§0.23, 0.24 and 1.1` on the *Needs:* line of 1.2 and in the Dependencies of Layer 1; and make the entry under the supplier contracts, the Scope line and the docstring say the same. This is not a re-pointing to a roadmap on similar ground: it is the text the filed citation names, under the name the board gave it. (ObstructionToMixingPartIII §6.21 cites SimultaneousArithmeticRealization §1.1(e) and §1.2(d)–(e) for the same objects, so the clause letters (a) and (e) used here agree with it; that does not make the sections readable.)

**Summary.** One finding (P2), three small corrections and two format notes. The finding is a supplier citation that cannot be read: the definition of a setup, which the flux theorem's statement uses, cites a roadmap that has no text. The mathematics I recomputed (every Check, the scale arithmetic, the additions the package wrote beyond the filed text, the supplier unit) is correct. Eighteen of the nineteen sections name library files I could not open, so their declaration lists are unchecked (see Not verifiable).

Source independence: 22 passages compared with 3 sources (16 manuscript locators, the three declarations of OAI26lib Flux/Target.lean, and 3 further prose passages: the route of 2.8, the comparison of 4.17 and the comparison of 5.19), none shared; largest share OAI26lib, 19 of 35 locators (one locator line per section; 16 manuscript locators); contents compared with OAI26TSF (its §§10.1, 12.1–12.2 and 18 against 2.8, 4.17, 5.19 and 1.3: four isolated comparisons, no run of sections mapped): independent. OAI26lib is a folder of Lean files with no table of contents; of its 47 files named here only Flux/Target.lean could be read, so the grouping of files into sections was not compared with the files.

Research link: The flux theorem, the prediction of heights and the band theorem are steps of the formal proofs of the OpenAI Math Release (OpenAI, 2026) towards finiteness of Tate–Shafarevich groups of abelian varieties and rank equal to order of vanishing for elliptic curves over ℚ; this rests on the README's Summary and on OAI26TSF Theorem 12.3, §§10.1 and 12.1–12.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics, and importance and fit: the headlines are carried by github.com/openai/math, folder lean/OAI (Flux/Target.lean read: Setup, Answer, Theorem), which is not refereed; no refereed source states them. The field is mathematics (hyperfinite length categories, lattice optimisation): that test passes on its own.

## C01 — The *Needs:* line of 4.12 cites the supplier addition by its layer and in words, not as GraphConnectivityAndFlows §4.5

Line 394 reads "GraphConnectivityAndFlows Layer 4 (its section on tilted maximisers …)", while the Dependencies of Layer 4 (line 554), Scope and ownership (line 644), the supplier contracts (line 759) and the Checks of 4.12 all cite §4.5, the id the unit carries. A layer-level citation was the design's way of naming a section not yet written; the unit now exists with its id, so the *Needs:* line should read `GraphConnectivityAndFlows §4.5`, as the other four places do.

## C02 — The supplier unit says its targets are "the five clauses above", and it has six

The unit for GraphConnectivityAndFlows §4.5 labels (i), (ii), (ii′), (iii), (iv) and (v). Either say "the six clauses" or say that (v) records the generality of the other five; as written a reader cannot tell which clause is not a target, and 4.12 uses (ii′).

## C03 — The flux theorem's proof is located at "VerticalFluxReductionPartIII (its §18)" as if that section could be opened

Lines 3, 9, 58, 125, 135 and 660 say the conjunction is proved in VerticalFluxReductionPartIII §18. That roadmap is a filed target on the board with no text yet, and by the numbering convention of this family (line 21) its section 18 will carry an id k.18 there. Nothing here is false, since the filed text says the same and no section of this roadmap uses 1.3(b); but a reader should be told that the section is the family's §18 of a part that is planned, for instance "which VerticalFluxReductionPartIII is to prove, in the section the family numbers §18".

## N01 — "(§5.14(d) there)" in the Constants bullet (line 25) is a shorthand for another roadmap

Write `HyperfiniteLengthCategoriesPartII §5.14(d)` in full, as everywhere else.

## N02 — In the first Check of 4.15, "holds exactly when one of g_b, a_b is 1" means exactly one

The law is an exclusive or (mute at the composite fails if and only if the two agree); "exactly one of g_b, a_b is 1" removes the ambiguity. The second Check of 4.15 has the same phrase "exactly when one of".

## The adversarial pass

`Suggested.lean` declares nothing, so the table of Lean declarations has no row: the file is a module docstring (75 lines, read whole) and an empty namespace. The README targets:

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §4.5(i) two-tilt inequality (supplier unit) | general a, b, any sign of t − s | with w_s = w_t + (t − s)μ both sides differ by w_t(a) + w_t(b) versus w_t(a⊓b) + w_t(a⊔b); the term (t − s)μ(a⊔b) cancels | true | none |
| §4.5(ii) | chain 0<1<2, μ = 0,1,2, w = 0,3/2,2, s = 0, t = 1 | w_1 = 0, 1/2, 0; a = 2 is a 1/2-maximiser; b = 1 is a 1/2-maximiser of w_0; (t − s)(μ2 − μ1) = 1 = ε + ε′; join 2 and meet 1 are exact maximisers | true, bound attained | none |
| §4.5(ii′) and its negative control | K = ℚ, J = ℤ, s = 0, t = 1/2 | w_(1/2) = 0, 1, 1; a = 2; b = 1 with j ∈ {0, 1}; (t − s)(μ2 − μ1) = 1/2 ∉ ℤ | convexity needed, as stated | none |
| §4.5(iii) | μ constant, w = 0, chain 1<2 | every element maximises; 2 is not below 1 | strictness needed, as stated | none |
| §4.5(iv) | subsets of {1,2}, swap, f = 0 | orbit of {1} is {{1},{2}}, join {1,2} fixed | true | none |
| 1.1(d) price | Y = ⊥ | charge(pull ⊥) − charge(pull ⊥) − 0 = 0 | true | none |
| 1.2 Check, ends of total | V bare | charge(⊥) = tier_12·ht(den V) = 0, spill(f, ⊤) = dim f(⊤) − dim f(⊤) = 0 | true | none |
| 1.3 Check, sector (⊥, ⊥) | dim obj = 0 | gain 0 ≤ 0, penalty bound reads penalty(u) ≤ 0, only 1 ≤ dim obj fails | true | none |
| 2.4(b) clean maps | fst at (graph, ⊥) | charge(⊥_X) + charge(⊥_Y) + charge(⊤_X) ≤ charge(⊥_X), so charge(⊥_Y) = charge(⊤_X) = 0 | true | none |
| 2.4(b) equalities | f injective, U = ⊤, V = f(U′); f surjective, (f⁻¹V, ⊥) | charge(U′) ≤ charge(f U′); charge(V) ≤ charge(f⁻¹V) | true | none |
| 2.4 Checks, w = dim | c = 1; c = 0 at (⊤, ⊥) | charge_w(U) = dim U + dim den X; w-bare forces X = 0; dim ⊤ ≤ 0 fails | true | none |
| 2.5 boosts | U = ⊥; ρ = 1 + δ against 1 | bscore(⊥, ρ) = −2·lip·mean dim test(⊥ × zone y); bscore(U, 1 + δ) ≤ bscore(U, 1) | true | none |
| 2.6(a), 2.6(c) | K-lines: (U, N, f, g) = (0, K, id, 0), (0, K, id, id), (K, K, id, 0) | left 2·1; right 1+0+0+1, 0+0+1+1, 0+1+0+1 | true; general: both sides 2·dim(U ⊔ f ker) + 2·dim g(N) | none |
| 2.6(b) ink | every f_i = 0; general | bscore(blank g) = −lip·dim U − 2·lip·echo − ρ·ht U, so res tender = −2·lip·echo; Aware(0, v) gives v ≤ 0 ≤ v | true | none |
| 2.7(c) approval | constant family ⊥ on bare X | 0 ≤ v ≤ charge(⊥) = 0 | true | none |
| 2.8 prediction | U = yield d; ht(yield d) = 0 | res a ≤ (1 + δ)·ht(yield d); ht(yield d) ≤ ht W + lip·travel ≤ res a; height 0 gives res a = 0 | true | none |
| 3.9 act orientation | F = [[0,1],[0,0]] | eval_0 = x_1, eval_1 = 0, by eval_i(act F x) = Σ_j F(i, j) x_j of VerticalFluxReduction §1.1(d) | true | none |
| 3.10 scores | v = ρ·dim, ρ of each sign; v = −(dim)² on two lines | equality by the splice identity; −1 − 1 ≤ 0 − 4 fails | true | none |
| 3.10(b) | s⁻¹(U ⊓ ker r), dimensions | ⊥; dim s(rU) + dim(U ⊓ ker r) = dim U with zero meet | true | none |
| 3.11(a) scores | price along a move with lift g; −leak | tc_b(fU ⊔ V) = g(tc_a U) ⊔ tc_b V (tube_a surjective); widen(U ⊓ f⁻¹V) ≤ widen U ⊓ f⁻¹ widen V | true | none |
| 3.11(b) security | security ≤ Ej_14^n | charge ≤ Ej_14^n·Ej_19/Ej_21, leak ≤ Ej_14^n·Ej_19/(2·Ej_14·Ej_20), both EjS_17-tiny | true | none |
| 3.11(c)–(d) | constant page; ⊤ | denom = tier_19·target_j, pr = price_j/target_j; testCost(⊤) = 0, pr(⊤) ≤ dim/1000 | true | none |
| 4.12(a), (c) | x ≤ y; ⊤ | tl = 0, equality; pot_t(⊤) = pr(⊤) − 2t·dim | true | none |
| 4.12(d) through §4.5(ii′) | J the EjS_10-tiny elements | (t − s)·tl ∈ J and t − s ≥ Ej_10^(−n) give tl tiny | true | none |
| 4.12(e) | t = 0; t = 1/10 at ⊤ | pot_0(x) ≤ pr(x.hi) ≤ₐ pr(⊤); (1/5)·dim ≤ₐ dim/1000 fails | true | none |
| 4.13(c), (f) | diagonal of K; swap of K²; g = 0; f = 0 not surjective | 1 = 1, 2 = 2; 4 = 2·1 + 2; 1 = 0 + 1; 1 ≠ 2 | true | none |
| 4.13(e) tariff sizes | signs, E, R | 2q − n ∈ (x − 2, x]; |lip·res|E|/denom − 1| ≤ lip/denom ≤ Ej_16^k·Ej_5^k/Ej_19 | true | none |
| 4.14(b), Checks | two lines, third line N | 1 + 1 < 2 + 2 | true | none |
| 4.15(b) laws | q = 2, n = 0; q = 4, n = 1, a = (0,0,1,0), g = (0,0,0,1) | braid = (1,1,1,1); mute at i = 0 only; law's right side i = 0; without the correction i = 1 | true | none |
| 4.15(c) doubling | V over 𝔽₂, I a point | every swing is the identity, the diagonal is fixed and not a product | hypothesis needed, as stated | none |
| 4.16(a) | n ≤ Cloud_2 | (idx + 1)·Slack_2 ≤ Slack_1, since Slack_1/Slack_2 = 2^(Slackbits_1 − Slackbits_2) is infinite against idx | true | none |
| 4.17(a), (b) | U ≤ V; exact Numbers | free = left + right; pot(sorted) + pr(V) − pr(U⊔V) − free = sf(U⊓V) + sf(U⊔V) − sf U − sf V ≥ 0; expansion of invoice/denom recomputed term by term | true | none |
| 4.17(c) scale claims | Ejbits_30 against Q_0 and Slack_680000000 | Ejbits_30 = 2^(31·idx^(K+1)) < 2^(2^idx) = Q_0 ≤ Slack_680000000, by HyperfiniteLengthCategoriesPartII §5.14(b), (d) | true | none |
| 4.17(c) tendered | W = bincut V′ | charge(cut) + lip·tariff ≥ heat + lip·spend, with equality at W = bincut V′ | true | none |
| 5.18(c) credit | u = 1/10, u = 1/5, uniform | 0.20775, 0.403375, 0.40875 times dim V, against 0.75 | true | none |
| 5.18(d) select | floor, gain | pot_t(n) − pot_t(s) ≤ₐ (u − t)(mass n − mass s); gain margin (u − t)(2·dim V − dim s.lo) ≥ dim V/(20·tier_6) | true | none |
| 5.18(e) chain | N = EjN_6 steps | steps in [1/(20·tier_6), 1/tier_6] allow t_N ∈ [1/20, 1], compatible with [1/10, 1/5] | true | none |
| 5.19(a), (f) | N = M = 1 | 0, 1/20, 1/10, 3/20; j-steps 1/10, 1/20, 3/20, 1/10; without the clip 3/10 > 1/5 | true | none |
| 5.19(b) cardinality | (EjN_6 + 1)(EjN_9 + 1) | ≤ Ej_9^3 < Q_(K+1) < Cloud_2, by §5.14(d)–(e) there | true | none |
| 5.19(c) quiet | N equal drops Δ | N·Δ ≤ 2·dim V | true | none |

## Supplier citations of the *Needs:* lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GlobalAndLocalRegisters §2.5 | yes | yes | inputs with G, A, l ≤ L, Ω; d = 1/l (read) |
| 1.1 | GlobalAndLocalRegisters §3.7 | yes | heading and subject only | registers and arrows |
| 1.1 | GlobalAndLocalRegisters §5.13 | yes | yes | mills, clauses (i)–(vi) read |
| 1.1 | InterpolationAtRetainedPlaces §6.21 | yes | yes | pools (Ω small at G), paints, yield, Prediction (read) |
| 1.1 | ExtractionOfGaussianFlags §1.1 | yes | yes | (a) powers, (d) isomorphisms of powers |
| 1.2 | InterpolationAtRetainedPlaces §6.21 | yes | yes | paints of a pool |
| 1.2 | ObstructionToMixingPartII §1.1 | yes | yes | actions with scalar and gate (read) |
| 1.2 | ObstructionToMixingPartIII §6.21 | yes | yes | Veto(L, e, S) at (b), scales ≥ EjS_2 (read) |
| 1.2 | ActivationOfProjectedProductsPartII §4.14 | yes | heading and subject only | activation problems and certificates |
| 1.2 | SamplingFromExpandingNets §1.6 | yes | yes | Port(c, V) at (c) |
| 1.2 | SimultaneousArithmeticRealization §§1.1, 1.2 (through the Dependencies of Layer 1) | no | no | R01 |
| 1.3 | InterpolationAtRetainedPlaces §6.21 | yes | yes | Prediction(m, r) word for word in content |
| 1.3 | ExtractionOfGaussianFlags §2.9 | yes | yes | (a) templates with N, emit, penalty |
| 2.4 | RestrictionSpacesOfStations §5.17 | yes | yes | (b) weight and Lipschitz bound; trivial gauge in its Checks |
| 2.5 | SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5, 1.6, 1.7 | yes | 1.5(a), 1.6 and 1.7 by keyword; 1.1 and 1.4 heading only | scale with disc = 1/l; coupons and accept; blanket |
| 2.5 | GlobalAndLocalRegisters §§1.3, 2.5, 3.7, 3.9, 5.13 | yes | yes for 1.3 (bound M^20, empty menu), 3.9 (cap, cost, entropy reader), 5.13(v)–(vi) | cash clause matches bscore(U, 1 + δ) ≤ res S |
| 2.5 | InterpolationAtRetainedPlaces §§6.20, 6.21 | yes | yes | RichAt(E, d) with S, key and isomorphism |
| 2.6 | GlobalAndLocalRegisters §5.13 | yes | yes | as 2.5 |
| 2.7 | GlobalAndLocalRegisters §§3.7, 3.8, 3.9, 5.13 | yes | 5.13(v) yes; others heading only | zones of products of ores |
| 2.7 | InterpolationAtRetainedPlaces §6.21 | yes | yes | (a) orePi for pi |
| 2.8 | InterpolationAtRetainedPlaces §6.21 | yes | yes | |
| 2.8 | RestrictionSpacesOfStations §5.17 | yes | yes | Lipschitz bound |
| 3.9, 3.11, 4.13 | ExtractionOfGaussianFlags §1.1 | yes | yes | (a), (c), (d) |
| 4.12 | GraphConnectivityAndFlows Layer 4 (the unit §4.5 this package adds) | yes, as the unit | yes | (i), (ii′); C01 on the form of the citation |
| 4.14 | GlobalAndLocalRegisters §§4.11, 5.13 | yes | yes | depth completeness; 5.13(ii) |
| 4.14 | InterpolationAtRetainedPlaces §6.21 | yes | yes | Ω small for a pool |
| 4.16 | GlobalAndLocalRegisters §5.13 | yes | yes | (iii) the enumeration browse |
| 4.16 | SimultaneousNearMinimizers §4.17 | yes | by keyword | capacity, capture, the queue |

The sections of HyperfiniteLengthCategories and its Parts II, III, V and VI and of VerticalFluxReduction, which the *Needs:* lines name through the Dependencies paragraphs, were checked against the designs of those roadmaps on the board (their packages are not in this checkout): every cited id is a heading there, and I read HyperfiniteLengthCategories §§1.3(c) with its Checks and 3.7(c), Part II §§2.7(d), 3.8(e)–(f), 4.12(a)–(c), 4.13(a)–(e) and 5.14(a)–(f), Part III §§3.9(c)–(d) and 4.17(a)–(c), Part V §1.1, Part VI §4.14, and VerticalFluxReduction §§1.1(c)–(d), 2.3, 2.4(a)–(c) with its Checks, 2.5(a), 2.6(a) and 3.7(c).

Dependency check output: `depcheck: 164 roadmaps, 944 edges, 0 problem(s)`.

Section check output: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED), with the citations of roadmaps not on main read at the heads of the open pull requests that add ExtractionOfGaussianFlags, GlobalAndLocalRegisters, InterpolationAtRetainedPlaces, ActivationOfProjectedProductsPartII, ObstructionToMixingPartII, ObstructionToMixingPartIII, SamplingFromExpandingNets, RestrictionSpacesOfStations, SimultaneousFeasibilityOfPrices and SimultaneousNearMinimizers.

## Verified sound

- Declarations read: 0 (`Suggested.lean` declares none; its docstring names the four headlines and the carriers each lacks, and that is right: inputs, mills, pools, length categories, R_G and legality are in neither pinned library; `Mathlib/Analysis/Real/Hyperreal.lean` exists at the pin). No `#check` comparison was run, there being no declaration to elaborate. No padding, no sorry'd data, no `set_option`.
- Headline theorems: the flux theorem 1.3(b), the prediction of heights 2.8, the joint choice of peaks 4.17(c), the band theorem 5.19(e); none statable at the pins, each named in the docstring. The clauses that are statable against Mathlib (2.6(c), 4.13(f), 4.15(b), 5.19(f)) are lemmas of routes and are rightly left to the README.
- Targets read: 19 sections with all their clauses, and the six clauses of the supplier unit.
- Checks tested: 51 (47 in the README, 4 in the unit), all recomputed, none false, none vacuous in a way that hides a wrong variant.
- Locators verified: 16 in OAI26TSF and OAI26BSD (Definitions 10.2–10.4 and §10.1.2 on p. 273, the paragraph "Estimating height by optimization" and Theorem 10.7 on p. 274, §10.1.3 on p. 275, §12.1.1 on p. 328, Theorem 12.3 on p. 329, §12.2 on p. 330 with its two named paragraphs on p. 331, Definition 12.5 on p. 333, Proposition 18.3 on p. 477, Theorem 18.5 on p. 484; OAI26BSD Theorem 3.65 on p. 88, whose proof cites Theorem 18.5), and the three declarations of OAI26lib Flux/Target.lean (Setup with its nine fields, Answer, Theorem), which agree with 1.2(b), 1.3(a) and 1.3(b) clause by clause. The compared details hold in the text: δ = 1/E_15 (OAI26TSF line 13623), the bound 3000 of Proposition 18.3 (line 23850), the tolerance 1/E_34 of Theorem 10.7 (line 13690), the copies and sign changes of §10.1.3 (lines 13699–13720).
- Sibling citations checked: every cited section id of 20 roadmaps exists at the roadmap's current text (main, an open head, or a board design); the comparisons hold where cited (NonstandardExtensionsAndTransfer §4.8(a)–(b), which itself names this saturation statement; ComparisonSortingAndSelection §4.1, comparator stages; SlopesOfHermitianVectorBundles §3.1, θ ↦ E_{≥θ} non-increasing; `TauCeti.RankDegree` with a strictly monotone modular natural-number rank and a supermodular degree).
- Pinned declarations: `convexHull`, `convexHull_min`, `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.graph`, `ZMod`, `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`, `TauCeti.IsSubmodular.isSublattice_minimizers` exist in the files named.
- The supplier unit: Layer 4 of GraphConnectivityAndFlows on main ends at §4.4, so §4.5 is the next free id and no text there mentions it; the unit has the form of §4.4 (a `###` heading, a *Needs:* line in the supplier's style), is stated for a general lattice and ordered field and not for sectors, derives every clause from §4.1 in its route, and carries no record line and no gap. The supplier's `Suggested.lean` states nothing of Layer 4, so no declaration is owed. Nothing on main or at an open head states approximate maximisers at two tilts (searched by object).
- Ownership: no open roadmap and none on main states requests, the flux theorem, page bands, signed shift systems, browsable types or the tiny horizon (searched by object). The merge order has every supplier that has a place in it earlier than this roadmap (InterpolationAtRetainedPlaces is the last, directly before).
- Policy: no pull-request number, no machine path, no `lemma` keyword, every section has a locator, no computational algorithm; the pull request changes only the package folder (README, `Suggested.lean`, `additions.json`, the unit, `metadata.toml`, its report).
- Filed text: 19 sections compared; departures: none. Sections 1–19 of the filed text (board issue 42192) are carried as 1.1–5.19 with every clause, constant, status and citation; the statuses (definitions, T1, T2, "stated here", "proved in the collection's Lean development") are as filed; the filed addition to GraphConnectivityAndFlows is carried as the unit §4.5 with its clauses (i)–(iv). Beyond the filed text the package adds 2.4(d), 2.6(c), 4.13(f), 5.19(f), clauses (ii′) and (v) and the third inequality of (ii) in the unit, and the Checks; all were verified above. The filed route of §12(d) reads "(ii) with errors through EjS_10" and the README uses (ii′), which states exactly that.

## Not verifiable

- The declaration lists of OAI26lib in the Locator lines of 1.1, 1.2 (Request.lean) and 2.4–5.19 (the 45 other files of Flux, and RankCircuits/NSA/StrongSat.lean: 46 files): only Flux/Target.lean is in the cache. I tried to fetch Band.lean, Mesh.lean and Request.lean through the sources service; it refused the host as being in no licence class, and I vouched for nothing. The three attempts wrote requests under new keys for a work the manifest already settles as OAI26lib; I removed that file, which held nothing else, and ask for no text.
- That "proved in the collection's Lean development" holds for each section: nothing was built, here or by the package.
- The packages of HyperfiniteLengthCategories (and Parts II, III, V, VI) and VerticalFluxReduction as they stand on their own board pull requests: I read their designs in this checkout, which may differ from their package heads.
- That page positions of the manuscript extractions are the printed page numbers: taken from the manifest's note; the extraction shows no running heads.
- 4.16(b), saturation for families indexed by all maps ℕ → ℕ: it fails for infinite internal sets of an ultrapower along an ultrafilter on ℕ (NonstandardExtensionsAndTransfer §4.8(b)), so it depends on the collection's universe (HyperfiniteLengthCategories §§1.1–1.3), whose construction I did not re-derive. The README says as much in its Relation, and the status is T2.
- SimultaneousArithmeticRealization §§1.1 and 1.2: R01.

## Source issues

- none

## For the human reviewers

- **Licence.** All three sources are files of github.com/openai/math at commit 25d68c0 (Apache-2.0 per the manifest's note), machine-written and unrefereed; the manifest records them as author pages. `Suggested.lean` declares nothing, so no declaration is adapted from that library.
- **Not tested.** OAI26lib has the largest share of the locators (19 of 35) and only Flux/Target.lean could be read; the wording and the grouping of the other 46 files were not compared with the README.
- **A supplier with no text.** SimultaneousArithmeticRealization is cited by this roadmap, by ObstructionToMixingPartIII and by InterpolationAtRetainedPlaces §6.20, and has no accepted design and no place in the merge order; when it is accepted it must be placed before all three.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "839798b6d7f166ef9ac59936e838e7000acfefee", "job": "RT-VerticalFluxReductionPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
