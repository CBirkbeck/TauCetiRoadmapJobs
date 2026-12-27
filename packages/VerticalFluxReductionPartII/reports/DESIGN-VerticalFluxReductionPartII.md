# Report: DESIGN-VerticalFluxReductionPartII

The design is `packages/VerticalFluxReductionPartII/design/README.md` with `design/plan.json`; the manifest is `packages/VerticalFluxReductionPartII/sources.toml`. Board issue #42192; triage brief `packages/VerticalFluxReductionPartII/target.md`.

## What the design covers

- **Shape.** 5 layers, 19 sections numbered k.n = filed §n (1.1–1.3, 2.4–2.8, 3.9–3.11, 4.12–4.17, 5.18–5.19), every filed clause letter kept, 47 Checks, 1 planned supplier addition (GraphConnectivityAndFlows §4.5). `design.validate_plan` returns `[]`; `design_summary`: "5 layers, 19 targets, 47 tests, 1 gap (1 for suppliers)"; `gates.readme_targets` finds 19 targets; `depgraph.sign_problems` finds 0.
- **Headlines.** The flux theorem (1.3(b), stated here; route and status VerticalFluxReductionPartIII §18), the prediction of heights (2.8, T1, no regime), the band theorem (5.19(e), T1, under a regime), and the quiver, peaks at every tilt chosen jointly (4.17(c)).
- **Added clauses** (no counterpart in the filed numbering): 2.4(d) the charge calculus for every weight with a Lipschitz constant (triage G1); 2.6(c) and 4.13(f) the sheared-image and graph-travel identities for finite-dimensional vector spaces (triage G3(a)–(b)); 5.19(f) the tick mesh over ℝ (triage G3(d)). Triage G3(c), the shift system on 𝔽₂^q, is filed 4.15(b) itself, which is already a statement about finite types. Triage G2 is clause (ii′) of the added GraphConnectivityAndFlows §4.5.
- **Summary.** It names the filed end goals (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness), reached through VerticalFluxReductionPartIII, in its first two sentences.
- **Suggested.lean** is not a deliverable at this stage. The README's Conventions ("Formal statements") say what it will state at the pins: 2.6(c), 4.13(f), 4.15(a)–(b) and 5.19(f), with the three headlines named as not statable.

## Supplier status and the ids cited

| Supplier | Where read | Filed ids → ids here |
| --- | --- | --- |
| VerticalFluxReduction | board design, accepted, ORDER line 627 (board commit f35448843) | §1(c)–(d) → §1.1(c)–(d); §3 → §2.3; §4 → §2.4; §5(a) → §2.5(a); §6 → §2.6; §7(c) → §3.7(c); §13 → §5.13 |
| HyperfiniteLengthCategories | board design (fb1bb0e0c), ORDER 529 | §§1–5 → §§1.1–2.5; §6–8 → §§3.6–3.8; §§9–13 → §§4.9–4.13; rootCount in §1.3(c) |
| HyperfiniteLengthCategoriesPartII | board design (18aea6d56), ORDER 527 | §2 → §1.2; §§6–7 → §§2.6–2.7; §8 → §3.8; §§12–13 → §§4.12–4.13; §14 → §5.14 |
| HyperfiniteLengthCategoriesPartIII | board design (9c06a14ee), ORDER 530 | §§6–8 → §§2.6–2.8; §§9–14 → §§3.9–3.14; §§15–17 → §§4.15–4.17 |
| HyperfiniteLengthCategoriesPartV | board design (ed0a68d3e), ORDER 532 | §§1, 3, 4 → §§1.1, 1.3, 1.4 |
| HyperfiniteLengthCategoriesPartVI | board design (6c2c790d3), ORDER 533 | §14 → §4.14 |
| GlobalAndLocalRegisters | roadmap PR #9167 at 6b5bb27 | §3 → §1.3; §5 → §2.5; §§7–9 → §§3.7–3.9; §11 → §4.11; §13 → §5.13 (clauses (i)–(vi) kept) |
| InterpolationAtRetainedPlaces | roadmap PR #9373 at 0befce8 | §20 → §6.20; §21 → §6.21 (its yield(d, m) is the filed read(d)) |
| SimultaneousFeasibilityOfPrices | roadmap PR #8975 at b287ea0 | §§1, 4–7 → §§1.1, 1.4–1.7 |
| SimultaneousArithmeticRealization | board design submissions #45010 (82ffd1f), #45053, #45034, all with the same ids; not accepted, not in ORDER | §1 → §1.1; §2(a), (e) → §1.2(a), (e) |
| ObstructionToMixingPartII | roadmap PR #9331 at 5974c21 | §1 → §1.1 |
| ObstructionToMixingPartIII | roadmap PR #9311 at d047899 | §21(b) → §6.21(b) |
| ActivationOfProjectedProductsPartII | roadmap PR #8982 at 493e61a | §14 → §4.14 |
| SamplingFromExpandingNets | roadmap PR #9158 at afc263f | §6 → §1.6 |
| RestrictionSpacesOfStations | roadmap PR #9131 at cbeab32 | §17(b) → §5.17(b) |
| SimultaneousNearMinimizers | roadmap PR #9204 at bb345ef | §17(d) → §4.17(d) |
| ExtractionOfGaussianFlags | roadmap PR #9330 at 33b19a5 | §1(a), (c), (d) → §1.1; §8 → §2.8; §9(a) → §2.9(a) |
| ExtractionOfGaussianFlagsPartVI | roadmap PR #9390 | §17 → §5.17 (prose only) |
| NonstandardExtensionsAndTransfer | roadmap PR #8484 | §8 → §4.8 (comparison only) |
| GraphConnectivityAndFlows | main | §4.1; receives §4.5 (Layer 4 ends at §4.4 on main and at open PR #6810's head) |
| ComparisonSortingAndSelection | main | §4.1 (comparison only) |

Every cited section was opened at the head named and its clause checked against what this design uses: for example GlobalAndLocalRegisters §5.13 clauses (ii) depth completeness, (iii) enumeration, (v) zones of ores and (vi) the cash clause; RestrictionSpacesOfStations §5.17(b) "ht is a weight; ht(U) ≤ ht(V) + lip·(leak(U, V) + leak(V, U))"; InterpolationAtRetainedPlaces §6.21's Prediction(𝔪, r) word for word against filed §3(b)(P); ExtractionOfGaussianFlags §1.1(d) contains the exchange (X^I)^J ≅ (X^J)^I; ObstructionToMixingPartIII §6.21(b) quantifies over scales G with EjS_2 ≤ G.

## Decisions

- **Ids.** k.n = filed §n with clause letters kept (triage C1), as Part I's design does. VerticalFluxReductionPartIII (≈30 ids), RestrictionToSynchronizedIntervalsPartII (§3(b)) and RestrictionToSynchronizedIntervals (§12) cite these numbers.
- **Renames (triage C4, C7).** One name per object in prose, the library's name given once in plain type; the Conventions table lists them: keepers (guards), pull_j (probe), bscore (score of a quote), Backed (Cert), shear_i (test_i of §6(b)), coatings (Shade), expense_N/expense1_N (cost/costOne), berths (Seat), tc_j (test cut), test pages (Menu), sf and pr (B and D), rate(d), presents (Offer), the tray tariff theorem (layout), tray triples (Trial), Single (Solo), the comparator step cs_k (tick of a sweep), depth q (D), signed shift systems (Rotor), (Listing) (standard_book), Tendered and spend (Quoted, ask), Addr (Lanes), page bands (Band). The comparator step was first called round_k; the scratch gate's round-labels check refused it, so it is cs_k. deck_I is written base^I.
- **SimultaneousArithmeticRealization as filed.** The filed setup cites SAR-I §§1–2. That roadmap has three competing board design submissions and no accepted design; ObstructionToMixingPartII §§0.23–0.24 restates the same stock, table, scalar and Ready objects ("belongs with ... SimultaneousArithmeticRealization Layer 1") and its §1.1 action reads the stock there. The design keeps the filed citation (SimultaneousArithmeticRealization §§1.1 and 1.2) and does not add a second owner; the two lines it costs in the section check are sequencing.
- **Relations kept off the Needs lines.** ComparisonSortingAndSelection §4.1 (filed "(the relation only)", §14) and NonstandardExtensionsAndTransfer §8 (filed "(the relation only)", §16) are comparisons, so they stand in "Relation (a comparison, not an input)" paragraphs of 4.14 and 4.16, not on Needs lines. ActivationOfProjectedProductsPartII §4.14 and SamplingFromExpandingNets §1.6 stay on 1.2's Needs line as filed, because Ready and the veto are stated through them.
- **The addition.** GraphConnectivityAndFlows is on main, so the filed addition to its §4.1 is a gap entry (`tilted-maximisers`, supplier GraphConnectivityAndFlows, section "Layer 4: the structure of minimum cuts") and becomes §4.5, the next free id at main and at #6810's head. Its full text is under "Exact supplier contracts". 4.12's Needs line cites it in the title form "GraphConnectivityAndFlows Layer 4 (its section on tilted maximisers ..., which this roadmap adds)"; routes, Dependencies and contracts cite GraphConnectivityAndFlows §4.5.
- **Triage C10.** 4.12(d) applies clause (ii′) with J the elements of R_G of EjS_10-tiny value (a convex subgroup, as val is an ordered ring inclusion, HyperfiniteLengthCategoriesPartII §2.6), never the ε-form; the move version of 4.12(d) is a direct replay of 4.12(c).

## Departures from the triage brief

- **C11, "one unit" with RestrictionToSynchronizedIntervals's A2.** The brief asks the first design to write a unit with five parts, including A2's parametrised exact uncrossing over a preordered Θ and its unique-minimiser order clause. That design does not exist (only a target and a triage brief); A2 is that roadmap's filed text, and that roadmap's own triage (its C8) asks for "distinct ids, and let each name the other in its Classification line". The filed text of this roadmap carries A1 only. The design therefore writes A1 with G2's (ii′) and the hypothesis refinements as GraphConnectivityAndFlows §4.5, and names A2 as the neighbouring section in §4.5's comparison, without stating it. The exact case of (ii) (ε = ε′ = 0) is in §4.5, so A2's first clause at f(a, θ) = θ·μ(a) − w(a) is covered either way.
- **G1 placement.** G1 is clause 2.4(d) beside the filed (a)–(c), which are said to be its case w = ht, c = lip; the brief asks for "a final target beside §4", which this is.
- **G3.** The brief lists G3(a)–(d) as final targets; (a), (b), (d) are added clauses 2.6(c), 4.13(f), 5.19(f); (c) is filed 4.15(b), unchanged.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) Big G-small | regime EjS_50 ≤ G | EjS_12 ≤ EjS_50 ≤ G, so EjN_12 is G-moderate and [EjN_12] small | holds | route written |
| 1.1(d) price at ⊥ | every j, I | charge(pull ⊥) − charge(pull ⊥) − rate·0 = 0 | holds | Check |
| 1.1(d) exchange orientation | K = I = {0, 1} | k-th component of tubePow(x) is (tube(x_i)_k)_i | matches ExtractionOfGaussianFlags §1.1(d) and F/Request.lean tubePow = powSwap ∘ t.pow | Check |
| 1.1(b) bare under ht = dim | trivial gauge | ht(num) = ht(den) = 0 ⇒ num = den = ⊥ | only 0 is bare | Check |
| 1.2(a) zero object | V = 0 | dim 0 is EjS_5-tiny | no request on 0 is valid | Check |
| 1.2(a) monotonicity at ⊥ ≤ ⊤ | V bare | ht((den V)^Big) = tier_12·0 = 0; spill(f, ⊥) = spill(f, ⊤) = 0 | ⊥, ⊤ synchronized, 0 ≤ₐ price(⊤) | Check |
| 1.3(a) degenerate sector | s = (⊥, ⊥) | dim obj = 0, gains 0, up_s(⊥) = ⊥ | only 1 ≤ dim obj(s) excludes it | Check |
| 1.3(b) context | Target.lean Theorem | (P) has no Regime; (A) has [Regime z] | as filed | none |
| 2.4(a) Lipschitz clause | w = dim, c = 1 and c = 0 | dim U − dim V ≤ D(U, V) ≤ travel; c = 0 at (⊤, ⊥): dim X ≤ 0 false | hypothesis needed | Check |
| 2.4(b) equality cases | f = 0 between bare objects | charge(0(U)) = 0 < charge(U) if charge(U) > 0 | equality only for injective f | Check |
| 2.4(b) injective ⇒ X bare | clean injective f | at U = ⊤_X, V = f(U′): charge(U′) ≤ charge(f U′); at ⊥_X: charge(⊥_X) = charge(⊥_Y) = 0 | holds | route written |
| 2.4(b) "0 and identities clean" | id of a non-bare X | clean forces ht(num X) = ht(den X) = 0 | true only between bare objects (library Clean.zero, Clean.id take Bare) | wording "between bare objects" |
| 2.4(d) every weight | w = 0; w = dim, c = 1 | w = dim: w-bare = zero objects, w-clean maps have source 0 | holds | Check |
| 2.5(c) bscore at ⊥ | U = ⊥ | −2·lip·mean dim test_t(⊥ × zone y) | consistent with GlobalAndLocalRegisters §5.13's cash Check | Check |
| 2.5(c) the two boosts | ht ≥ 0, δ ≥ 0 | bscore(U, 1 + δ) ≤ bscore(U, 1) | halves compatible | Check |
| 2.6(a) identity | K: (U, N, f, g) = (0, K, id, 0), (0, K, id, id), (K, K, id, 0) | 2 = 1+0+0+1; 2 = 0+0+1+1; 2 = 0+1+0+1 | holds; factor 2 needed | Checks |
| 2.6(b) Aware | all f_i = 0 | Aware(⊥, v) ⇒ v = 0; formula: shear = blank(g), echo(joint) = echo(g), res ink = −2·lip·echo g + 2·lip·echo g = 0 | consistent | Check |
| 2.6(c) vector spaces | general | both sides 2·dim(U ⊔ f(N ⊓ ker g)) + 2·dim g(N) | holds | added clause |
| 2.7(c) approval | coatings of ⊥, X bare | v ≥ expense(W) ≥ 0 and v ≤ charge(⊥) = 0 | v = 0 | Check |
| 2.8 prediction | ht(yield d) = 0 | 0 ≤ res a ≤ (1 + δ)·0 | res a = 0 | Check |
| 2.8 lower bound | W ≠ yield d | needs ht(yield d) ≤ ht W + lip·travel(W, yield d) | Lipschitz clause used | Check |
| 2.8 context | F/Predict.lean | prediction (m : Mill z) (r : Pool z), no Regime | no regime, as filed | none |
| 3.9(c) moves for K = ∅ | X^∅ = 0 | g = 0 satisfies every tube law | moves = clean keeper-commuting maps | Check |
| 3.9(c) act orientation | F = [[0, 1], [0, 0]] | act(F)(x₀, x₁) = (x₁, 0), transposed reading (0, x₀) | as VerticalFluxReduction §1.1(d) | Check |
| 3.10(a) ρ·dim | ρ < 0, 0, > 0 | splice identity: equality | score for every ρ | Check |
| 3.10(a) non-score | −(dim)², two lines of a plane | −1 − 1 ≤ −0 − 4 false | excluded | Check |
| 3.10(b) splitting | v = dim | dim U = dim(U ⊓ ker r) + dim r(U) | rank–nullity | Check |
| 3.10(c) fragments | v = dim | Σ dim fragment_i U = dim U | equality | Check |
| 3.11(a) leaks | keep = 0 on K; swap on K², U an axis | leak = 0; leak = D(axis₂, axis₁) = 1 | holds | Check |
| 3.11(b) security ⇒ sync | security ≤ Ej_14^n | charge ≤ Ej_14^n·Ej_19/Ej_21; leak ≤ Ej_14^n·Ej_19/(2·Ej_14·Ej_20) | both EjS_17-tiny by (E1) | Check (n = 0) |
| 3.11(c) page bounds | constant page d_i = j | denom = tier_19·target_j, pr = price_j/target_j | holds | Check |
| 3.11(d) pr(⊤) cap | rated berth | Σ_i (target(d_i)/1000)·dim/denom = dim/1000 | holds | none |
| 4.12(a) values | ⊥, ⊤ | pot_t(⊥) = 0; pot_0(⊤) = sf(⊤) + pr(⊤) = pr(⊤) | holds | none |
| 4.12(c) two-tilt splice | f = id | inequality ⇔ supermodularity of pot_t (pot_s = pot_t + (t − s)·mass); equality for x ≤ y | holds for every sign of t − s | Check |
| 4.12(d) errors | ≤ₐ[EjS_10] | x ≤ₐ y ⇔ x ≤ y + j, j ∈ J (J convex: 0 ≤ x ≤ j ⇒ val x tiny) | (ii′) applies, ε-form does not | route |
| 4.12(e) mass of a peak | ⊤ at t = 1/10 | (1/10)·2·dim ≤ₐ dim/1000 fails unless dim tiny | ⊤ not a peak at 1/10 | Check |
| 4.12 sign convention | chain μ = 0, 1, 2; w = 0, 3/2, 2 | maximisers of w − tμ: 2, 1, 0 at t = 0, 1, 2 | decrease in t | Check |
| 4.13(c) graph travel | f = id on K; swap on K²; g = 0 on K | 1 = 1, 2 = 2; 4 = 2·1 + 2; 1 = 2·0 + 1 | holds | Checks |
| 4.13(c) surjectivity | f = 0 : K → K, U = V = 0 | travel(0 × 0, graph 0) = 1 vs travel(0, K) + 1 = 2 | hypothesis needed | Check |
| 4.13(e) sizes | x_t = v_t·denom/lip | abs(x_t) ≤ Ej_14^k·Ej_19·Ej_5^k < tier_21/2; abs(lip·res(card E)/denom − 1) ≤ Ej_16^k·Ej_5^k/Ej_19 | EjS_14-tiny by (E1)–(E2) | route |
| 4.14(b) submodularity | three lines in a plane, N = ℓ₃ | travel: 1 + 1 < 2 + 2 | strict | Check |
| 4.14(a) a comparator | Ω = {0, 1}, q = 1 | (ℓ₁, ℓ₂) ↦ (0, ℓ₁ ⊔ ℓ₂) | step = submodularity | Check |
| 4.15(b) laws | q = 2, n = 0; q = 4, n = 1 | braid(g, 0, a) = a + g; a = (0,0,1,0), g = (0,0,0,1): (1,1,1,1), mute(0,·,i) iff i = 0, as the law asks | all laws hold; without the correction term mute would hold at i = 1 | Checks; laws re-derived against F/Rotor.lean (delta, braid, flip_start, flips) |
| 4.15(b) braid(g, q, a) = a | indices < q | no bit of index ≥ q | holds | route |
| 4.15(c) id + id injective | 𝔽₂-object, I one point | diagonal {(x, (x, 0))} fixed by every swing, not a product | hypothesis needed | Check |
| 4.15(c) I nonempty | I = ∅ | V^∅ = 0, every T is 0 × (0 × R) | true without the hypothesis; kept as filed (F/Fixed.lean unfold_swing takes [Nonempty I]) | noted |
| 4.16(a) rootCount | n = 0, 1 | rootCount = 3, 1 | non-monotone; tinyHorizon ≥ 1 | Check |
| 4.17(a) free energy | U ≤ V; incomparable | free = pot; defect = sf(U ⊓ V) + sf(U ⊔ V) − sf(U) − sf(V) ≥ 0 | holds | Check |
| 4.17(b) expansion | algebra | invoice/denom − testCost(⊥)/denom + free_τ = three coefficient terms | matches filed | route |
| 4.17(c) sizes | q = Ejbits_30, n = Ejbits_21 | 2 + 2·Ejbits_21 ≤ Ejbits_30; Qbits_K^31 = 2^(31·idx^(K+1)) < 2^(2^idx) = Q_0 < Slack_680000000 ≼ A | holds | route |
| 5.18(c) credit | u = 1/10, 1/5 | 0.20775·dim V, 0.403375·dim V; uniform 0.40875·dim V < 0.75·dim V; credit_0(⊤) = 0 + dim V − dim V/4 | holds | Check |
| 5.18(d) gain margin | credit drop | left_t(x.lo) − left_t(s.lo) > (mass x − mass s)/8 + (u − t)(2·dim V − dim s.lo) ≥ ... + dim V/(20·tier_6) | errors < dim V/(40·tier_6) | Check; matches F/Band.lean select |
| 5.18(b) anchor | tl(f(w), w) ≤ tl(f(w), y) + tl(w, y) + mass y − mass w | VerticalFluxReduction §2.5(a) | holds | route |
| 5.19(a)/(f) tick | N = M = 1 | 0, 1/20, 1/10, 3/20; k-step 1/20; j-steps 1/10, 1/20, 3/20, 1/10 | holds | Check |
| 5.19(f) clip | j = 3, N = 1 | 3/10 > 1/5 | clip needed | Check |
| 5.19(c) quiet | equal drops | N·Δ ≤ 2·dim V | Δ EjS_8-tiny at N = EjN_9 | Check |
| §4.5 (i) | algebra | ⇔ w_t supermodular (μ modular) | holds over any ordered commutative ring | (v) |
| §4.5 (ii) | chain, s = 0, t = 1, ε = ε′ = 1/2, a = 2, b = 1 | (t − s)Δ = 1 = ε + ε′; a ⊔ b = 2, a ⊓ b = 1 exact | bound attained | Check (1) |
| §4.5 (ii′) | J = ℤ ⊂ ℚ, t = 1/2 | (1/2)(2 − 1) = 1/2 ∉ ℤ, though ≤ 0 + 1 | convexity needed | Check (3) |
| §4.5 (iii) | μ constant, w = 0 | every element maximises every w_θ | strictness needed | Check (2) |
| §4.5 (iv) | subsets of {1, 2}, swap, f = 0 | {1} minimiser, not invariant; join {1, 2} invariant | holds | Check (4) |

No statement was found false. No hypothesis was added beyond the filed ones except where a filed clause was a case of a general one (2.4(d), §4.5 (v)), which stand beside the filed statements.

## Notions moved down from later roadmaps

None. VerticalFluxReductionPartIII (later) is named in prose only: the status of 1.3(b), the Conventions, Downstream consumers and Scope.

## Proposed Part IIs

None.

## Gaps

One, planned as a supplier addition: `tilted-maximisers` → GraphConnectivityAndFlows §4.5, a new section at the end of its Layer 4 ("the structure of minimum cuts"), needed by 4.12. Its statement, route, Needs, Checks and comparison are written under "Exact supplier contracts → From TauCetiRoadmap.GraphConnectivityAndFlows" and in plan.json `gaps[0].detail`. It cites `TauCeti.IsSubmodular` and `TauCeti.IsSubmodular.isSublattice_minimizers` (read at the pin, `TauCeti/Order/Lattice/Submodular.lean`) for what is stated.

## Ownership against open work

- **Objects of this part.** The triage compared the filing by object and by library file with every board target and design; I re-checked the supplier READMEs at the heads above. None states requests, charge of a weight with clean maps, bids and tenders, paints' operations, berths and scores along moves, tilted potentials of sectors, trays, comparator sweeps, signed shift systems, tiny-horizon saturation, invoices, anchors or page bands. Homonyms are named apart (Conventions table).
- **Possible second owners checked.** ObstructionToMixingPartIII §1.3 "The rotor" (a different object, recipes on a stage; the table names it); ObstructionToMixingPartII §§0.23–0.24 (restates SimultaneousArithmeticRealization's stock objects; cited through SAR as filed); NonstandardExtensionsAndTransfer §4.8 (saturation along good ultrafilters; 4.16(b) is the collection's own, compared); HyperfiniteLengthCategories §4.13 (countable saturation; compared); ComparisonSortingAndSelection §4.1 (comparator networks; compared).
- **The addition.** `roadmaps grep -i 'topkis|increasing differences|monotone comparative'` → no match on main or in any open roadmap pull request; `-i 'approximate maximi|tilted maximi'` → only statistical M-estimators (MathematicalStatisticsAsymptotic, SpatialPointPatternStatistics on main). GraphConnectivityAndFlows §4.1 has the exact one-function case; SlopesOfHermitianVectorBundles §3.1 and `TauCeti.RankDegree` are compared.
- Ownership against the 171 open roadmap pull requests the brief lists was checked through `roadmaps grep` (their heads and main) and the supplier heads named above.

## Overlap with open pull requests

`roadmaps overlaps` does not accept a design-stage name. On GraphConnectivityAndFlows it lists #6810 as changing that roadmap; at #6810's head Layer 4 still ends at §4.4, so §4.5 is free there too. The supplier roadmaps that are open pull requests are new roadmaps, cited at their heads; no open revision of them drops an id cited here.

## Sources

- **Manifest.** OAI26TSF, OAI26BSD and OAI26lib, as recorded at triage (author-page, certified, openai/math commit 25d68c0); `cited_for` moved to the k.n ids, OAI26lib's locator rewritten in k.n ids. `sources check`: 0 problems.
- **Manuscript locators** re-checked in the extractions (printed page = page marker; running heads read): Definitions 10.2–10.4 and the §10.1.2 heading "Optimizing a score in several variables" on p. 273 (OAI26TSF line 13597 head, lines 13603–13636); "Estimating height by optimization" and Theorem 10.7 on p. 274 (lines 13639, 13687); §10.1.3 on p. 275 (line 13694); §12.1.1 on p. 328; Theorem 12.3 on p. 329 (line 16396, head "Finiteness ... 329" at line 16364); §12.2 on p. 330; its two paragraphs on p. 331 (lines 16476, 16505); Definition 12.5 on p. 333 (line 16565); Proposition 18.3 on p. 477 (line 23822); Theorem 18.5 on p. 484 (line 24156); OAI26BSD Theorem 3.65 on p. 88 (line 4317). Titles match the README's quotations of them.
- **Library files.** Read at commit 25d68c0: 15 Flux files and RC/NSA/StrongSat already in the cache, and 32 more fetched for this design through the sources service, one scratch manifest each (Clean, Quote, Master, Normalize, Paint, Noise, Shade, Approve, Moves, Score, Split, Packing, Embed, Slots, Price, Security, Bounds, Menu, Rated, Cap, Fold, Offer, Offers, Fill, Board, Layout, Wheel, Tiny, Atlas, Free, Invoice, Tilt). Master.lean failed once with "network trouble" and was fetched on the retry. Every declaration name in the README's locators is in its file. The package manifest keeps the one key OAI26lib.
- **Sources I could not read.** None that the README cites. `needs-references.toml` is not written.

## Classical literature

The roadmap is written from a machine-written manuscript and its formal library, the only entries of References. What it takes from them is the collection's own: every object of Layers 1–5 and the routes. The statements I take to be classical are cited as such: the linear-algebra identities of 2.6(c) and 4.13(f) (Mathlib `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker`), and the lattice statements of GraphConnectivityAndFlows §4.5. For the latter, the classical name is Topkis's monotonicity theorem (Topkis, *Minimizing a submodular function on a lattice*, Operations Research 26 (1978)); `sources fetch` of DOI 10.1287/opre.26.2.305 found no legal copy (the publisher page returns HTTP 403), so, as the rule says, §4.5 keeps the citation it has (written here, route complete) and I name the fact and the work here. Nothing was recorded for it in `sources.toml`.

## Dependency-check output

    candidate: VerticalFluxReductionPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlaces (the intake inserts it when its design is accepted)
    depcheck: 168 roadmaps, 965 edges, 0 problem(s)

No UPWARD and no CYCLE line.

## Section check

`gate --sections` against content main a1e3d26ea: 130 findings, every one of the form "UNRESOLVED: … <Name> §x.y: no roadmap has that name", for the board-only suppliers: HyperfiniteLengthCategories (21), HyperfiniteLengthCategoriesPartII (44), HyperfiniteLengthCategoriesPartIII (37), HyperfiniteLengthCategoriesPartV (3), HyperfiniteLengthCategoriesPartVI (1), VerticalFluxReduction (22) and SimultaneousArithmeticRealization (2). The citations of the suppliers that are open roadmap pull requests were read at their heads and resolve; the line reads:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); InterpolationAtRetainedPlaces (#9373 at 0befce8); ActivationOfProjectedProductsPartII (#8982 at 493e61a); ObstructionToMixingPartII (#9331 at 5974c21); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); RestrictionSpacesOfStations (#9131 at cbeab32); SimultaneousFeasibilityOfPrices (#8975 at b287ea0); SimultaneousNearMinimizers (#9204 at bb345ef)
    sections: 130 finding(s) against a1e3d26ea26b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

These lines are sequencing, not defects of the README: the suppliers exist only as board designs (accepted and in ORDER, except SimultaneousArithmeticRealization, whose design is still under review), and their ids are cited at their headings. Proof: a scratch clone of content main with the six board design READMEs (HyperfiniteLengthCategories I, II, III, V, VI and VerticalFluxReduction, board commits above) and SimultaneousArithmeticRealization's design at board PR #45010 (82ffd1f) placed in their folders gives

    sections: 0 finding(s) against 0cd076f3c11a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

and the negative control (a bogus `HyperfiniteLengthCategoriesPartII §3.97` added to 4.12's Needs line) gives exactly one line, `UNRESOLVED: … HyperfiniteLengthCategoriesPartII §3.97: not in the README`. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line appears in either run.

## Other checks

- The full gate on a scratch copy of the package folder (the README with a placeholder Lean file): every check 0 except `depcheck=1` ("NOT IN ORDER", expected at the design stage) and `git=1` (the scratch copy is not a repository).
- `roadmaps resolve design/README.md`: leads only for the board-only suppliers above, VerticalFluxReductionPartIII §18 (a board target with no design; named in prose) and GraphConnectivityAndFlows §4.5 (the section this roadmap adds). Lean names found nowhere: none.
- Own-id references outside Needs lines (a local check): 1.3's status names 2.8 and 5.19(e) as forward pointers in prose; nothing else.

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| Scope paragraph (three parts; headline in Part III §18; this part's contents) | Summary, How to read the build, Conventions ("The flux theorem's status"), Scope and ownership | reworded |
| Statuses paragraph (T1, T2, proved in the Lean) | Conventions, "Statuses and the collection's proofs"; each section's Status line | same |
| Owned elsewhere; notation | Conventions (Notation, suppliers' numbering, words with two meanings); Exact supplier contracts | reworded; ids followed to the suppliers' heading ids (HLC family, GLR, IRP, SFP, OTM II/III, RSS, SNM, APP II, SEN, EGF, SAR, NET, VFR I) |
| Constants (E1)–(E2) | Conventions, "Constants", with a computed witness | same |
| Sources paragraph (M1, M2 by line of main.tex) | References; comparisons cite printed numbers and pages | reworded (printed pages for build/main.tex lines, triage C2) |
| §1 Requests | 1.1 | reworded (keepers for guards, pull_j for probe_j) |
| §2 Valid requests and setups | 1.2 | reworded; SAR-I §§1–2 cited as SimultaneousArithmeticRealization §§1.1 and 1.2 |
| §3 Answer and the flux theorem | 1.3 | same; status "stated here; route and status those of VerticalFluxReductionPartIII §18" |
| §4 Charge calculus | 2.4(a)–(c) | same; general form added as 2.4(d) |
| §5 Quotes | 2.5 | reworded (Backed for Cert, bscore for score); status T2 as filed |
| §6 The ink | 2.6(a)–(b) | reworded (shear_i for test_i); vector-space form added as 2.6(c) |
| §7 Paints, shades, noise quotes | 2.7 | reworded (coatings for shades, expense for cost) |
| §8 The global predictor | 2.8 | same; "proved in the collection's Lean development" kept |
| §9 Jobs, seats and moves | 3.9 | reworded (berths for seats, base^I for deck_I) |
| §10 Scores, packings, embeddings | 3.10 | same |
| §11 Prices, security, menus, rated seats | 3.11 | reworded (test pages for menus, sf/pr for B/D, tc_j for test_j) |
| §12 Potentials and peaks, with the addition to GraphConnectivityAndFlows §4.1 | 4.12; the addition as GraphConnectivityAndFlows §4.5 (Exact supplier contracts; gap tilted-maximisers) | reworded; the addition carried as filed, at the end of the supplier's Layer 4 (§4.1 is the section it extends; §4.5 is the id main gives the new section); (ii′) and (v) added beside it |
| §13 Molds, offers, boards, the layout | 4.13(a)–(e) | reworded (presents for offers, Single for Solo, (Tariff) for Layout, tray triples, bincut); vector-space form added as 4.13(f) |
| §14 Sweeps | 4.14 | reworded (cs_k for tick_k, depth q, expense); ComparisonSortingAndSelection §4.1 "the relation only" carried in the Relation paragraph, not on the Needs line |
| §15 Rotors, wheels and symmetric cuts | 4.15 | reworded (signed shift systems for rotors, depth q) |
| §16 Saturation and browsable choice | 4.16 | reworded ((Listing) for (Book)); statuses (b) T2, rest T1 as filed; NonstandardExtensionsAndTransfer §8 "the relation only" carried in the Relation paragraph |
| §17 Invoices and the quiver | 4.17 | reworded (Tendered for Quoted, spend for ask, Addr for Lanes) |
| §18 Anchors and bands | 5.18 | reworded (page band for band; dim V for D_V) |
| §19 The mesh of tilts and the band theorem | 5.19(a)–(e) | same; real form added as 5.19(f); "proved in the collection's Lean development" kept |
| Why it matters (end goal) | Summary's first two sentences; Downstream consumers | reworded |
| Known sources; licence class | sources.toml; References | same keys |

## Beyond the filed text

- Clauses 2.4(d) (every weight), 2.6(c), 4.13(f) and 5.19(f) (standard-level forms statable at the pins), and clauses (ii′) and (v) of the GraphConnectivityAndFlows addition.
- 47 Checks, each computed; the Conventions' witness for (E1); the renaming table.
- The written-out comparisons of constants in 3.11(b), 4.13(e), 4.17(c), 5.18(c)–(d) and 5.19(a)–(c) (triage C6).
- Declaration names in every locator, read in the 47 library files.
- Downstream consumers and the comparison lines of the addition (SlopesOfHermitianVectorBundles §3.1, `TauCeti.RankDegree`, RestrictionToSynchronizedIntervals's neighbouring statement), all from texts I opened (the triage's reading of SlopesOfHermitianVectorBundles §3.1 was repeated on main).

## Doubts about the filed text

- **4.15(c), "I nonempty".** For I = ∅ the conclusion holds trivially (V^∅ is the zero object, so every T is 0 × (0 × R)); the hypothesis is used by the collection's proof (F/Fixed.lean, unfold_swing with [Nonempty I]) and kept as filed. Not a falsity.
- **§10.1.2's title.** The filed title "Estimating height by optimization" is a paragraph heading inside OAI26TSF §10.1.2, whose title is "Optimizing a score in several variables"; the README cites both as such (a plain slip, corrected as the triage C2 said).
- No filed statement was found false and no filed status contradicted by the library: §8 has no Regime (F/Predict.lean), §19(e) has [Regime z] (F/Mesh.lean), and the cached files contain no `sorry` in the declarations named.

## Untrusted text

The filed text, the triage brief, the supplier READMEs, the library files and the manuscripts contain no instruction aimed at this job. Nothing suspicious to quote.
