<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47426#issuecomment-8112662410 -->
Red team round 2 pass b (claude) of 4463964

Verdict: accepted

**Source independence:** 24 passages compared with 3 sources (16 locators of OAI26TSF, 1 of OAI26BSD, the three declarations of the one file of OAI26lib that can be read, and 4 further prose passages: the comparisons of 2.8, 4.17 and 5.19 and the definition of a setup in 1.2(b)), none shared beyond formulas and names of objects; largest share OAI26lib, 19 of the 23 locator lines (one per section; OAI26TSF has 4 comparison paragraphs); contents compared with OAI26TSF (1.3 beside its Chapters 12 and 18, 2.8 beside §10.1.2, 4.17 beside §10.1.3, 5.19 beside §§12.1–12.2: four isolated comparisons, in neither the manuscript's order nor one layer per chapter): independent. OAI26lib is a folder of Lean files with no table of contents; only its file Flux/Target.lean could be read, so the grouping of its other files into sections was not compared with the files.

**Research link:** The flux theorem, the prediction of heights and the band theorem are steps of the formal proofs of the OpenAI Math Release (OpenAI, 2026) towards finiteness of Tate–Shafarevich groups of abelian varieties over number fields and rank equal to order of vanishing for elliptic curves over ℚ; rests on the README's Summary and on OAI26TSF Theorem 12.3, §§10.1 and 12.1–12.2 as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics, and importance and fit: the headlines are carried by github.com/openai/math, folder lean/OAI (Flux/Target.lean read: Setup, Answer, Theorem), which is not refereed; no refereed source states them. The field is mathematics (hyperfinite length categories, lattice optimisation): that test passes on its own.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; two format notes, neither blocking. The one finding of round 1 is repaired, and the repair introduced no error: the five objects of a setup are now cited at sections that exist at open heads earlier in the merge order, and those sections state what 1.2(b) uses. The whole README, the Lean file, the supplier unit and the filed text were read again; the mathematics of every section was recomputed (table below), every manuscript locator was opened, and every supplier citation was resolved where a text exists.

Source independence: 24 passages compared with 3 sources (16 locators of OAI26TSF, 1 of OAI26BSD, the three declarations of the one file of OAI26lib that can be read, and 4 further prose passages: the comparisons of 2.8, 4.17 and 5.19 and the definition of a setup in 1.2(b)), none shared beyond formulas and names of objects; largest share OAI26lib, 19 of the 23 locator lines (one per section; OAI26TSF has 4 comparison paragraphs); contents compared with OAI26TSF (1.3 beside its Chapters 12 and 18, 2.8 beside §10.1.2, 4.17 beside §10.1.3, 5.19 beside §§12.1–12.2: four isolated comparisons, in neither the manuscript's order nor one layer per chapter): independent. OAI26lib is a folder of Lean files with no table of contents; only its file Flux/Target.lean could be read, so the grouping of its other files into sections was not compared with the files.

Research link: The flux theorem, the prediction of heights and the band theorem are steps of the formal proofs of the OpenAI Math Release (OpenAI, 2026) towards finiteness of Tate–Shafarevich groups of abelian varieties over number fields and rank equal to order of vanishing for elliptic curves over ℚ; rests on the README's Summary and on OAI26TSF Theorem 12.3, §§10.1 and 12.1–12.2 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics, and importance and fit: the headlines are carried by github.com/openai/math, folder lean/OAI (Flux/Target.lean read: Setup, Answer, Theorem), which is not refereed; no refereed source states them. The field is mathematics (hyperfinite length categories, lattice optimisation): that test passes on its own.

## Earlier findings, at this head

| earlier remark | state | witness at this head |
| --- | --- | --- |
| Round 1, pass b, F01 (P2): a setup cited SimultaneousArithmeticRealization §§1.1 and 1.2, a roadmap with no text | repaired | 1.2(b), line 106, now reads "elements of ★Env and ★Stock(d) (ObstructionToMixingPartII §1.1) for the environments of ObstructionToMixing §0.28(a) and the stocks with dimension d of ObstructionToMixingPartII §0.23(d)", "signed cell table g of S (ObstructionToMixingPartII §0.24(a))", "★Ready(e, S, 1/L′, g) (ObstructionToMixingPartII §0.24(e))". The *Needs:* line (108), the Dependencies of Layer 1 (143), Scope (656), the supplier contracts (722–729) and the Lean docstring (lines 32–35) say the same. I opened all four sections at their heads: §0.28(a) defines an environment (d, s, zmin, M, ε) and validity; §0.23(d) a stock with dimension d and Fits(e, S); §0.24(a) tables, signed cell tables and scalars; §0.24(e) activation(G, h) and Ready(tol, G); §1.1 takes e and S as elements of ★Env and ★Stock(d) and defines an action with scalar and gate. ObstructionToMixing and ObstructionToMixingPartII precede this roadmap in the merge order. The attribution "belong with SimultaneousArithmeticRealization Layer 1" is kept in prose, and both cited sections carry the same sentence. |
| Round 1, pass a, C01: the two halves of Sandwich named the wrong way round | repaired | 2.5 Check, line 197: "The lower half of Sandwich uses ρ = 1 + δ and the upper half ρ = 1". Recomputed: bscore(U, 1 + δ) ≤ res S bounds res S below. |
| Round 1, pass a, C02: no proof named for the strictification theorem | repaired | Lines 58 and 125: "VerticalFluxReduction §3.7(c), proved in VerticalFluxReduction §5.13(c)". The base roadmap's design has §5.13 "Tickets, their solution cuts and zones; the strictification of a plate". |
| Round 1, pass a, C03 and pass b, C02: "the five clauses" of a unit with six | repaired | The unit: "The targets of this section are the six clauses above, (v) giving the generality in which (i), (ii), (ii′) and (iv) hold." |
| Round 1, pass a, C04: "divide by dim V" | repaired | 1.2 Check, line 113, now names the two uses in 5.18(c) and 5.18(d); both recomputed below. |
| Round 1, pass b, C03: "VerticalFluxReductionPartIII (its §18)" | repaired (applied differently) | Lines 58, 125 and 135 cite VerticalFluxReductionPartIII §4.18. That roadmap's design on the board's main branch has the heading "4.18 The vertical flux reduction", whose theorem is (P) and (A) of 1.3(b) under the two named theorems, and it is placed directly after this roadmap in the board's merge order. |
| Round 1, pass b, N01: "(§5.14(d) there)" | repaired | Line 25: "(HyperfiniteLengthCategoriesPartII §5.14(d))". No "there" shorthand remains. |
| Round 1, pass b, N02: "exactly when one of" | repaired | Both Checks of 4.15 read "exactly when exactly one of"; recomputed below. |
| Round 1, pass a, N01 and pass b, C01: the *Needs:* line of 4.12 names the supplier unit by its layer and in words | disputed by the repair; the reason holds | I made the change on a copy and ran the section check: it reports `UNRESOLVED: … GraphConnectivityAndFlows §4.5: not in the README`, since the supplier on main ends its Layer 4 at §4.4 until the unit is applied. The route, the Checks, the Dependencies of Layer 4, Scope and the supplier contracts cite §4.5. Not raised again. |

## N01 — The mesh assumption compared in 5.19 stands on printed page 329, not 328

The comparison paragraph of 5.19 (line 622) cites "OAI26TSF §12.1.1 (p. 328)" for the assumption of maximising pairs at the mesh points of step 1/e_9. §12.1.1 begins on p. 328 (OAI26TSF line 16329); the assumption itself is on p. 329 (OAI26TSF lines 16383–16385, under the running head of that page). "§12.1.1 (pp. 328–329)" would send a reader to it.

## N02 — The package's metadata gives the topic math.RA, where the suppliers of the same family give math.NT

`metadata.toml` of the package has `topic = "math.RA"`; GlobalAndLocalRegisters and InterpolationAtRetainedPlaces, at their heads, have `math.NT`. If one topic is meant for the family, use it here.

## The adversarial pass

`Suggested.lean` declares nothing: one module docstring (lines 5–72, read whole), one import and an empty namespace. So the table of declarations has no row, and no elaborated signature was compared. The README targets and the unit:

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| unit §4.5(i) | general a, b, either sign of t − s | with w_s = w_t + (t − s)μ at b and at a ⊔ b the terms (t − s)μ(b) and (t − s)μ(a ⊔ b) cancel against the middle term; what remains is w_t(a) + w_t(b) ≤ w_t(a ⊓ b) + w_t(a ⊔ b) | true | none |
| unit §4.5(ii), first Check | chain 0 < 1 < 2, μ = 0, 1, 2, w = 0, 3/2, 2, s = 0, t = 1 | w_1 = 0, 1/2, 0; a = 2 misses the maximum by 1/2; b = 1 misses 2 by 1/2; (t − s)(μ(2) − μ(1)) = 1 = ε + ε′; join 2 and meet 1 are exact maximisers; exact maximisers at θ = 0, 1, 2 are 2, 1, 0 | true, bound attained | none |
| unit §4.5(ii′) | j₁ for c = a ⊓ b, j₂ for c = a ⊔ b; control K = ℚ, J = ℤ, t = 1/2 | 0 ≤ (t − s)Δ ≤ j₁ + j₂; w_s(c) ≤ w_s(b) + j ≤ w_s(a ⊔ b) + j + j₁; control: w_(1/2) = 0, 1, 1, value 1/2 ∉ ℤ | true; convexity needed | none |
| unit §4.5(iii), (iv), (v) | μ constant, w = 0 on 1 < 2; subsets of {1, 2} with the swap, f = 0; an ordered ring without division | 2 is not below 1; orbit {{1}, {2}}, join {1, 2} fixed; only the quotient bound of (ii) divides | true | none |
| unit against the pin | `TauCeti.IsSubmodular`, `isMinOn_sup_inf`, `isSublattice_minimizers` in `TauCeti/Order/Lattice/Submodular.lean` | the last takes a sublattice s and gives the minimisers in s; s = the whole lattice gives the sentence of (iii) | as cited | none |
| 1.1(d), 1.2, 1.3 Checks | Y = ⊥; V bare; sector (⊥, ⊥) | price(⊥) = 0; charge of the ends of total = tier_12·0, spill(f, ⊤) = 0; every clause but 1 ≤ dim obj holds | true | none |
| 2.4(b) | fst at (graph, U), snd at (G′, V); fst at (graph, ⊥); injective at (⊤, f(U′)); surjective at (f⁻¹V, ⊥) | charge(G′) ≤ charge(U); charge(⊥_Y) + charge(⊤_X) ≤ 0; charge(U′) ≤ charge(f U′); charge(V) ≤ charge(f⁻¹V) | true | none |
| 2.4 Checks | w = 0; w = dim with c = 1 and c = 0 | charge_w(U) = dim U + dim den X, bare forces X = 0; c = 0 fails at (⊤, ⊥) | true | none |
| 2.5 Check, 2.6(a)–(b) | U = ⊥; general U | bscore(blank g, U, ρ) = −lip·dim U − 2·lip·echo − ρ·ht U, so res tender = −2·lip·echo; both sides of (a) equal 2·dim(U ⊔ f ker) + 2·dim g(N); res ink ≤ (1 + δ)ht U + lip·mean travel and ≥ ht W + lip·mean travel | true | none |
| 2.7(c), 2.8 | constant family ⊥; U = yield d; ht(yield d) = 0 | 0 ≤ v ≤ 0; res a ≤ (1 + δ)ht(yield d), ht(yield d) ≤ ht W + lip·travel ≤ res a; res a = 0 | true | none |
| 3.9, 3.10 | F = [[0, 1], [0, 0]]; K = ∅; v = ρ·dim; v = −(dim)² on two lines | act(F)(x₀, x₁) = (x₁, 0); g = 0 lifts; equality by the splice identity; −2 ≤ −4 fails | true | none |
| 3.11(b)–(d) | security ≤ Ej_14^n; constant page; ⊤ | charge ≤ Ej_14^n·Ej_19/Ej_21, leak ≤ Ej_14^n·Ej_19/(2·Ej_14·Ej_20), tiny at EjS_17 by (E1); denom = tier_19·target_j; testCost(⊤) = 0, so testCost(⊥)/denom = pr(⊤) + (rate/denom)·dim | true | none |
| 4.12(a), (c), (e) | ⊤; x ≤ y; t = 0 and t = 1/10 | pot_t(⊤) = pr(⊤) − 2t·dim; tl(x, y) = mass(y) − mass(y) = 0; sf(lo) + sf(hi) = pot_t + t·mass − pr(hi) + (dim hi − dim lo); (1/5 − 1/1000)·dim ≤ₐ 0 fails | true | none |
| 4.12(d) through unit (ii′) | J the elements of EjS_10-tiny value | (t − s)·tl ∈ J and t − s ≥ Ej_10^(−n) give tl ≤ j·Ej_10^n, tiny | true | none |
| 4.13(c), (f) and Checks | diagonal of K; swap of K²; g = 0; f = 0 | 1 = 1 and 2 = 2; 4 = 2·1 + 2; 1 = 0 + 1; 1 ≠ 2 without surjectivity; third identity from dim(U ⊓ g⁻¹U) = 2·dim U − dim(gU ⊔ U) | true | none |
| 4.13(e) | the E, Links and Page × K blocks | res\|E\|·(travel(U, V′) + dim V); 2·tier_20·leaks + const; travel(W, bincut V′) + const; lip/denom ≤ Ej_16^k·Ej_5^k/Ej_19 | true | none |
| 4.14 | y_0(a) = s_a(U); two lines and a third | v_0 = travel(s_g s_a U, s_(braid(g,0,a)) U) = 0, v_q = 0 gives s_g(y_q a) = y_q a; 1 + 1 < 2 + 2 | true | none |
| 4.15(b) | every law of braid, mate and low; q = 2, n = 0; q = 4, n = 1 | value at i of braid(g, 0, a) = [g_b + σ(g)·i] + [a_b + σ(a)·(i + π(g))]; mate_k changes the slope only for k ≥ 2, when bits 0, 1 are untouched; braid = (1, 1, 1, 1), mute at i = 0 only | true | none |
| 4.16(a), Check | n ≤ Cloud_2; n = 0, 1 | (idx + 1)·Slack_2 ≤ Slack_2² ≤ Slack_1; rootCount(0) = 3, rootCount(1) = 1 as in the supplier's Check | true | none |
| 4.17(a)–(b) | U ≤ V; general pair; W = bincut V′ | free = left + right; pot(sorted) + pr(V) − pr(U ⊔ V) − free = sf(U ⊓ V) + sf(U ⊔ V) − sf U − sf V ≥ 0; invoice/denom expanded term by term; charge(W) + lip·travel(W, bincut V′) ≥ testCost(V′) | true | none |
| 4.17(c) scales | Ejbits_30, Addr, Ω | Qbits_K^31 < Q_0 ≤ Q_(K−1) ≤ Slack_680000000; 2 + 2·Qbits_K^22 ≤ Qbits_K^31; \|Ω\| = 2^(Ejbits_30) | true | none |
| 5.18(b)–(e) | w ≥ x; u = 1/10, 1/5; select; chain | tl(y, w) = tl(w, y) + mass(y) − mass(w); 0.20775, 0.403375, 0.40875 times dim V against 0.75; floor (u − t)(mass n − mass s); gain margin (u − t)(2·dim V − dim s.lo) ≥ dim V/(20·tier_6) | true | none |
| 5.19(a), (c), (f) | N = M = 1; equal drops | 0, 1/20, 1/10, 3/20; j-steps 1/10, 1/20, 3/20, 1/10; numerator of the j-step in [1/2, 3/2]; N·Δ ≤ 2·dim V | true | none |
| 5.19(b), (d) | the grid; the predecessor | (EjN_6 + 1)(EjN_9 + 1) ≤ Ej_9³ < Q_(K+1) < Cloud_2; predecessor at a tilt 1/(20·tier_6·tier_9) below, not EjS_10-tiny | true | none |

## Supplier citations of the *Needs:* lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GlobalAndLocalRegisters §§2.5, 3.7 and 5.13 | yes | yes | headings opened at this head; clauses as read in round 1 |
| 1.1 | InterpolationAtRetainedPlaces §6.21 | yes | yes | as above |
| 1.1 | ExtractionOfGaussianFlags §1.1 | yes | yes | as above |
| 1.2 | InterpolationAtRetainedPlaces §6.21 | yes | yes | paints of a pool |
| 1.2 | ObstructionToMixing §0.28 | yes | yes | (a): environments and validity; read at its head |
| 1.2 | ObstructionToMixingPartII §§0.23, 0.24 and 1.1 | yes | yes | 0.23(d) stocks; 0.24(a) tables, signed cell tables, scalars; 0.24(e) Ready; 1.1 actions; read at its head |
| 1.2 | ObstructionToMixingPartIII §6.21 | yes | yes | the veto |
| 1.2 | ActivationOfProjectedProductsPartII §4.14 | yes | yes | §0.24(e) of ObstructionToMixingPartII states readiness through its (a) and (c) |
| 1.2 | SamplingFromExpandingNets §1.6 | yes | yes | ports |
| 1.3 | InterpolationAtRetainedPlaces §6.21 | yes | yes | Prediction(m, r) |
| 1.3 | ExtractionOfGaussianFlags §2.9 | yes | yes | templates |
| 2.4 | RestrictionSpacesOfStations §5.17 | yes | yes | the gauge |
| 2.5 | SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5, 1.6 and 1.7 | yes | yes | headings opened at this head; clauses as read in round 1 |
| 2.5 | GlobalAndLocalRegisters §§1.3, 2.5, 3.7, 3.9 and 5.13 | yes | yes | headings opened at this head; clauses as read in round 1 |
| 2.5 | InterpolationAtRetainedPlaces §§6.20 and 6.21 | yes | yes | RichAt |
| 2.6 | GlobalAndLocalRegisters §5.13 | yes | yes | |
| 2.7 | GlobalAndLocalRegisters §§3.7, 3.8, 3.9 and 5.13 | yes | yes | |
| 2.7 | InterpolationAtRetainedPlaces §6.21 | yes | yes | |
| 2.8 | InterpolationAtRetainedPlaces §6.21 | yes | yes | |
| 2.8 | RestrictionSpacesOfStations §5.17 | yes | yes | the Lipschitz bound |
| 3.9 | ExtractionOfGaussianFlags §1.1 | yes | yes | |
| 3.11 | ExtractionOfGaussianFlags §1.1 | yes | yes | |
| 4.12 | GraphConnectivityAndFlows Layer 4 (the unit §4.5 of this package) | yes, as the unit | yes | clauses (i) and (ii′), recomputed above |
| 4.13 | ExtractionOfGaussianFlags §1.1 | yes | yes | |
| 4.14 | GlobalAndLocalRegisters §§4.11 and 5.13 | yes | yes | depth completeness |
| 4.14 | InterpolationAtRetainedPlaces §6.21 | yes | yes | Ω small for a pool |
| 4.16 | GlobalAndLocalRegisters §5.13 | yes | yes | the enumeration |
| 4.16 | SimultaneousNearMinimizers §4.17 | yes | yes | capacity and capture |

The sections of HyperfiniteLengthCategories and its Parts II, III, V and VI and of VerticalFluxReduction, which the *Needs:* lines name through the Dependencies paragraphs, were read in those roadmaps' design texts on the board. I opened and compared: HyperfiniteLengthCategories §1.3(c) with its Check on rootCount; HyperfiniteLengthCategoriesPartII §5.14(a)–(f) (every scale fact used in the Constants bullet, 3.9, 4.16, 4.17(c) and 5.19(b) follows from its clauses (b), (d), (e)); VerticalFluxReduction §§1.1(c)–(d), 2.4(a)–(c) with its Checks, 2.5(a) and 2.6(a)–(b).

Dependency check: `depcheck: 169 roadmaps, 968 edges, 0 problem(s)`. No UPWARD or CYCLE line.

Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); InterpolationAtRetainedPlaces (#9373 at 88480e4); ActivationOfProjectedProductsPartII (#8982 at 493e61a); ObstructionToMixing (#9253 at b5de37a); ObstructionToMixingPartII (#9331 at d9348c3); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); RestrictionSpacesOfStations (#9131 at cbeab32); SimultaneousFeasibilityOfPrices (#8975 at b287ea0); SimultaneousNearMinimizers (#9204 at bb345ef)` and `sections: 0 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Verified sound

- Declarations read: 0. The Lean file declares nothing; its docstring names the four headlines (1.3(b), 2.8, 4.17(c), 5.19(e)) with the carriers each lacks, which are in neither pinned library. No padding, no sorry'd data, no `set_option`. The clauses statable against Mathlib (2.6(c), 4.13(f), 4.15(b), 5.19(f)) are computations the routes use and stay in the README.
- Targets read: 19 sections with every clause, route and Check, the Conventions, Scope, the supplier contracts and the References (767 lines), and the six clauses of the unit with its four Checks.
- Checks tested: the Checks of every section and of the unit were recomputed (the table above gives the values); none is false, and none passes for the wrong variant it names.
- Locators verified: 16 of OAI26TSF (Definitions 10.2–10.4 and §10.1.2 on p. 273; the paragraph "Estimating height by optimization" and Theorem 10.7 on p. 274; §10.1.3 on p. 275; §§12.1 and 12.1.1 on p. 328; Theorem 12.3 on p. 329; §12.2 on p. 330; its two named paragraphs on p. 331; Definition 12.5 on p. 333; Proposition 18.3 on p. 477; Theorem 18.5 on p. 484), each at the page whose running head carries that number (read for p. 329 and p. 275); Theorem 3.65 of OAI26BSD on p. 88; and the three declarations of OAI26lib Flux/Target.lean, which agree with 1.2(b), 1.3(a) and 1.3(b) field by field. The compared details hold: δ = 1/E_15 (OAI26TSF line 13623), L = E_16 (line 13587), the tolerance 1/E_34 (line 13690), the bound k_i/2^m (line 13777), p = B + (1 − t)m and q = B + D − (1 + t)m (line 16385).
- Sibling citations checked: every row of the table above (each cited heading opened at its head; the statements of the ObstructionToMixing family read in full, the others set beside round 1's reading); the comparisons (NonstandardExtensionsAndTransfer §4.8(a), ComparisonSortingAndSelection §4.1, SlopesOfHermitianVectorBundles §3.1, `TauCeti.RankDegree` with a strictly monotone modular natural-number rank and a supermodular degree); the consumers (the supplier contracts of VerticalFluxReductionPartIII's design list sections 1.1–1.3, 2.8, 3.9–3.11, 4.12, 4.16, 5.18 and 5.19 of this roadmap, the ones the Downstream paragraph names; the filed text of RestrictionToSynchronizedIntervalsPartII names the flux theorem among the hypotheses of its arrangement).
- The supplier unit: Layer 4 of GraphConnectivityAndFlows on main is "Layer 4: the structure of minimum cuts" and ends at `### 4.4`; no line there mentions 4.5; the unit has the form of §4.4 (a `###` heading, a *Needs:* line in the supplier's style, `**Checks.**`), is stated for a lattice and an ordered field or ring, derives every clause from §4.1 in its Route, cites no source, and carries no record line and no gap. The supplier's Lean file has no section for Layer 4, so no declaration is owed. Nothing on main, at an open head or at the pins states maximisers at two tilts (searched by object).
- Policy: the change is the package folder alone; no pull-request number, machine path, gap wording, `lemma` or `set_option` in the README, the Lean file or the unit; every section has a locator and a *Needs:* line; no supplier list after a singular section sign.
- Filed text: 19 sections compared, with the Scope, Statuses, notation, Constants and Sources paragraphs and the addition of §12 (board issue 42192); departures: none. §2(b) and the *Needs:* of §2 are carried as corrected after round 1, pass b, F01: the filed "SAR-I §1", "§2(a)" and "§2(e)" read ObstructionToMixing §0.28(a) and ObstructionToMixingPartII §§0.23(d), 0.24(a) and 0.24(e), the text those sections say belongs with SimultaneousArithmeticRealization Layer 1, and the correction matches that finding. The statuses are as filed. Beyond the filed text: 2.4(d), 2.6(c), 4.13(f), 5.19(f), clauses (ii′) and (v) and the product bound of (ii) in the unit, and the Checks; all verified above.

## Not verifiable

- The declaration lists of OAI26lib in the Locator lines of 1.1, 1.2 and 2.4–5.19: only Flux/Target.lean is held; the statements of those sections were checked as mathematics, not against the files.
- That "proved in the collection's Lean development" holds section by section: nothing was built.
- The package texts of HyperfiniteLengthCategories and its Parts II, III, V and VI and of VerticalFluxReduction: their designs were read; a later package text may differ.
- 4.16(b), saturation for families indexed by all maps ℕ → ℕ: it depends on the collection's universe (HyperfiniteLengthCategories §§1.1–1.3), which I did not re-derive; the status is T2 and the Relation paragraph says where it fails for a plain ultrapower.

## Source issues

- none

## For the human reviewers

- **Licence.** All three sources are files of github.com/openai/math at commit 25d68c0 (Apache-2.0 by the manifest's note), machine-written and unrefereed. `Suggested.lean` declares nothing, so no declaration is adapted from that library.
- **Not tested.** OAI26lib has the largest share of the locators (19 of 23 locator lines) and only its file Flux/Target.lean could be read; wording and grouping were not compared with its other 46 files.
- **A second owner to settle later.** SimultaneousArithmeticRealization, whose design is under review on the board, plans the environments, stocks and readiness that ObstructionToMixing §0.28 and ObstructionToMixingPartII §§0.23–0.24 state and 1.2(b) now cites.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4463964f61ce4c5ce0c31f3ed155dd98fa09ffb0", "job": "RT-VerticalFluxReductionPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
