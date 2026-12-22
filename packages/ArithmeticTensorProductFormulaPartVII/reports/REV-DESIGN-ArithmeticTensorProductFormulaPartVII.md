<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42389#issuecomment-7948805414 -->
Review (claude) of b0b320d

Verdict: needs_changes

**Source independence:** 24 passages compared with 3 sources (19 library files at their declarations, ATG Lemma 9.2, Lemma 10.1, Section 15.3 with display (15.2), OAI26 Theorem 13.1 and Lemma 13.3), none shared beyond formulas and a nine-word statement of the two errors that the mathematics forces; largest share OAI26lib, 115 of 126 file and number locators; contents compared with OAI26lib: it is a folder of modules with no table of contents, and the layers group its files by subject, not in an order it prints: independent.

**Research link:** the feedback class is the counterpart of the compression lemma of OpenAI, *Arithmetic tensor geometry* (2026), Lemma 10.1, and one of four inputs of that collection's induction giving flats over ℚ in every dimension, which its formal proofs about elliptic L-functions and Tate–Shafarevich groups take as given; README Summary, Layer 12 and ATG Lemma 10.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics, since every headline (1.4, 8.5, 9.3, 10.5, 11.1) is a declaration of the OpenAI library's Press folder, opened here, and the manuscripts are unrefereed preprints. Field: mathematics. Personal mathematics: the sources' author is OpenAI; no match with the pull request's author. Fit: rests on DecisionTreeComplexity and BooleanCircuitsAndBitArithmetic.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Section 4.2 states an equivalence and says it is proved in the library, but the filed text and the library have only the implication from a tile's quote to a stamp quote

   An implementer who reads "T2, proved in the library" at 4.2 (line 361, with the Locators and Status lines 367–369) will look for the converse in the library and not find it, and the filed statement has been replaced by a stronger one. The filed text, §4, statement (i) (board issue 40869) says that a quote for a tile's layout and demand *is* a quote for the request with one wire per (slot, port). The library has that direction only: in Pr/Sale.lean the declaration `quote` takes a quote of the layout and returns a stamp quote, and none of Pr/Sale.lean, Offer.lean, Auction.lean, Tile.lean, Exchange.lean, Protocol.lean or Step.lean has the other direction. The route of 4.3, the one user, needs only the filed direction (fairness from the form's price clause holds for every stamp quote, hence for every quote of the tile).

   The converse is true, and I checked it: the stamp quote of ArithmeticTensorProductFormulaPartIV §10.1(c) quantifies over a price p and a real y ≥ 0; all supplies of a shape's market have positive cost and the request has mark allowance 0, so at y = 0 its condition is exactly that of the tile's quote. So nothing false is asserted; the defect is the status and the departure from the filed form. The smallest change: state (i) as filed (a quote of the tile is a quote of the request), with the status T2 and the locator it has; if the converse is wanted, add it as a clause (ii) of 4.2 with status T1 and the one-line route "take y = 0", and say that the library has no declaration for it. Tested on the instance above: with y = 0 and μ = 0 the two conditions coincide, so the added clause is true and the filed clause keeps its library locator.

**Summary.** The design needs one change before it is accepted: section 4.2 states the comparison of quotes as an equivalence and calls it proved in the library, where the filed text and the library have one implication. Everything else I could check holds: the fifteen sampled sections agree with the library files at their locators, every by-hand inequality I recomputed is true, and every Check I evaluated is true. The citations of Parts V and VI could not be resolved, because their designs are not readable here; that is recorded under "Not verifiable" and for the human reviewers, not as a finding. There are four small corrections and two format notes, none blocking.

## C01 — Two citations of Part IV still carry the filed clause labels, which no heading of that roadmap has

In Conventions (line 21) the balance certificate is "of its §2(b)", and in the route of 6.1 (line 468) the sum over assignments is "§2(b)(v)". Everywhere else the README cites the same statements as ArithmeticTensorProductFormulaPartIV §2.2 and §2.2(v), and Part IV's design has the headings 2.1 and 2.2 only. A reader who searches for "§2(b)" finds no section. Write §2.2 and ArithmeticTensorProductFormulaPartIV §2.2(v).

The same holds for Part IX in 11.3 and in the Downstream consumers ("§2(c)", "§2(a)", "its §2"): Part IX has no design yet, so these are labels of its filed text. Say so in the Conventions line on the family (Part IX is cited by the labels of the family's specification), so that a reader does not look for headings.

## C02 — Layer 8 never says how many digit planes a cell has, nor why the capacity and pile hypotheses of 6.1 hold for the repacked row

The cut 6.1(ii) is stated for an m with 2·pile < m at every cell, and for boxes with N·mass ≤ cap and tax·mass ≤ cap. The draft of 8.1 has "a digit" in each cell word and "the sum of its digit indices" in the returns, and the route of 8.3 applies 6.1(ii), but neither fixes m or checks the three inequalities, so the draft is not determined as written. In the library the digit index of a cell ranges below cap = p^2040 (Pr/Protocol.lean, the definitions `cap` and `Digit`; its comment calls cap the stamp capacity and the digit count). Add to 8.1 that the digits are indexed below m = cap, and to the route of 8.3 one sentence of the by-hand kind used elsewhere: a box of the repacked row has mass at most 2·2^k·loadCap ≤ p^2003, so N·mass and tax·mass are at most p^2004 ≤ cap, and the piles are below cap/2. (I checked the first two bounds from N ≤ τ ≤ M, tax ≤ p and loadCap ≤ p^2002; the pile bound I did not recompute, so state it with its own count.)

## C03 — The contract line for BooleanCircuitsAndBitArithmetic §4.4(ii) is reindexed twice

Under "From TauCetiRoadmap.BooleanCircuitsAndBitArithmetic" the line reads: the strings of length m represent exactly the z with |z| ≤ 2^m − 1, "used with m − 1 in place of its m". The supplier's 4.4(ii), at its open head, says that the strings of length m + 1 represent exactly the z with |z| ≤ 2^(m+1) − 1. The line already has the substituted form, so "with m − 1 in place of its m" applied to it gives length m − 1, which is not what 5.2 uses. Quote the supplier's form (length m + 1, bound 2^(m+1) − 1) and then say it is used with m − 1 in place of its m, as the route of 5.2(i) does correctly.

## C04 — The Summary names the three end goals by roadmaps other than the ones the family's accepted Part III names for the same goals

The Summary gives ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, as the filed text does (board issue 40869, "Why it matters for the library"); all three exist as open roadmaps. The accepted design of ArithmeticTensorProductFormulaPartIII names, for the same three statements, TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, RankAndOrderOfVanishingForRationalEllipticCurves and TorsorPointsAndPairingIncrementsForTateShafarevichClasses, which are in the merge order. Nothing here is false, and the filed text decides for this part; but a reader of the family meets two sets of names for one chain. It would help to add a clause in the Summary's first sentence only if the authors of the family agree which names it uses; otherwise leave as filed. No change is required of this design alone.

## N01 — "a section the package adds" is a word of the process

In "From TauCetiRoadmap.DecisionTreeComplexity" (line 989) the new section is introduced as one "the package adds". The Scope paragraph already says "this roadmap adds them as the section DecisionTreeComplexity §1.5"; use that wording in both places.

## N02 — The manifest's locator for the library does not list every file the README names

Section 11.3 and the References name Stamp.lean, Deploy/Result.lean, Deploy/Scan.lean, Deploy/Code.lean, Euc/Mesh.lean, Euc/MeshProof.lean, Press/Geo/Strategy.lean, Transcendence/Schanuel/TensorPrice/Basic.lean and HeckeWeil/T/Exact/Laws.lean. The `locator` of `OAI26lib` in `packages/ArithmeticTensorProductFormulaPartVII/sources.toml` lists the Press folder, Wire/Bus.lean and three Press files only. A later round would add the others to that one entry's locator (the key stays one key).

## Questions for the author

- The filed text of Part VI (its §1, "What the press proves") states the press under meshes itself and gives Part VII §§9–11 as its route, and the filed text of this part (§11, Route) says that form (ii) "is Part VI §1's statement". The design says instead that 11.2 "has its one owner here" and that Part VI's design leaves the conclusion to this roadmap. I could not open Part VI's design. Does it still state the theorem in any section? If it does, the two roadmaps both own it.
- Part (c) of the planned DecisionTreeComplexity §1.5 has two halves: the iterate of step_x, which any text on decision trees could state, and the run through a pool Q with a transition map σ, which is the processor construction of 2.2. Would the second half sit better in 2.2, with §1.5(c) keeping the first? The filed text files both as the addition, so this is an offer, not a request.

## Adversarial table

Sampled sections, headline theorems and the section the finding touches. "Lib" is the library file opened at the locator.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.3 soundness, (i) | identity draft at λ = 0; Run(s, s; 0); qual against aim | width 0 ≤ 0; clause 6 budget 0·charge − 1 = 0 and the map is a projection with constants, free by Part IV §3.3 rule 3; audit = empty product 1 = [true]; qual(n) = 32rE − n ≤ 64rE. Lib: Pr/Stage.lean `Draft.Sound` has the eleven fields in this order, `Advance`, `Run` with 0 < n | holds | none |
| 1.4 composition (headline) | l = 0; gate count; precision | l = 0: (n·charge − 1) + 0 + 1 = n·charge > n·charge − 1; n·charge ≤ p·(E/H)·2^(10⁹·dp) ≤ E iff (10⁹ + 1)·M·S ≤ 10·S², true as S ≥ 2^(g·R); fee ≤ 2k·(P/q/T)·n·(T²/p^13)·q ≤ 2kn·E/p^13 ≤ E; aim − 2E = 2·32rE − 2E ≥ 32rE; qual(n + l) < qual(n) needs l > 0 and n < 32rE. Lib: Pr/Run.lean `next_near`, `append_sound`, `Run.trans` (l > 0, n + l ≤ p) | holds | none |
| 2.2 processors from trees | n = 0, 1, 2; Q = {T} | 0 < 1, 1 < 2, 3 < 4; with Q = {T}, T a node, no inbox stays in Q. Lib: Pr/Scan.lean `card_hull` (< 2^n), `processor` (time ≤ 8·ar·q, Stays) | holds | none |
| 2.3 scans | parity on bits 1, 0, 1; pool count | sum 0 in 𝔽₂, finish 1 − 2·0 = 1; pool ≤ #C + #I·#C·2^ℓ = (1 + #I·2^ℓ)·#C. Lib: `scan` has exactly this bound and the two time hypotheses | holds | none |
| 2.4 validators (used by 7.5, 10.2) | budgets | (q/p^300)·p^256 ≤ q ≤ 8mq for m ≥ 1 (a job runs at arity σ + 1 ≥ 1, Part IV §9.1(b)); log₂ of the state bound ≤ 1 + dH + p^256 + (p^32 + 1)(8dH + 1) < p^4096; p^400 + p^32·8dH ≤ p^500 | holds | none |
| 3.4(i) far exponents | limit 0, exponents −aim and aim − 1 | 2^(−aim) ≤ 2^(−aim): close; dist(2^(aim−1), 2^aim·ℤ) = 2^(aim−1) > 2^(−aim): not close. Lib: Pr/Stock.lean `Valid.far` (aim + limit ≤ abs exponent) | holds | none |
| 4.2 quotes | converse at y = 0 | Part IV §10.1(c) at μ = 0, all costs > 0, y = 0 is the tile's condition; Lib: Pr/Sale.lean `Tile.quote`, one direction only | true, but stronger than filed and than the library | R01 |
| 4.3 honest sellers | masses; empty tile of 4.1 | N·mass + mass = (N + 1)·mass, with mass = ⌈log₂ 2^mass⌉ copies; empty tile: Σ cash = 1 = tv, Bal at mass 0 by Part IV §2.2(iv) (1 ≤ 2^0, 1 ∈ ℤ), fair as 0 ≤ N·0 and 0 ≤ x + tax. Lib: Pr/Offer.lean `Honest`, `seller` (for every J and cap) | holds | none |
| 5.1 raw row | pile; bound of signs | pile(node) = mass + 2·Σ ω; Lib: Pr/Cell.lean `pile`, `gate_bound` (2^(pile + pile)); Pr/Exchange.lean `raw_good`, `W_eq`; Pr/Transfer.lean `exchange` (under OK sheets) | holds | none |
| 5.2 signed digits | m = 0, 1, 2 | m = 1: {−1, 0, 1}, 2 excluded; m = 2: 1 = 1 + 2·0 = −1 + 2·1; m = 0 with one position: both sides 0. Lib: Pr/Digit.lean `digits_exist` (abs z < 2^n), `Row.digits` | holds | none |
| 6.1 auction and cut | risk; cut hypotheses | risk(0, 1) = 1 + 2 = 3; Part IV §2.2(i) with m = risk and z = ζ gives the two stated inequalities; Σ lo ≤ b and Σ hi ≤ b is the kept set | holds | C01 (label) |
| 7.4 voted repacking | totals, banks | port total ≤ #X·loadCap ≤ H·p^2002 < H⁸; score ≤ (2M + 1)(M + 1)·M·(M·p^2002)², bank ≤ H·score < H⁸. Lib: Pr/Protocol.lean `summary_eq`, `good`, `small`, `load`, `W`, `safe`, `mixed`, `net_eq`, `valid` | holds | none |
| 7.5 survey jobs | hypotheses of 2.4 | laps 2^(h+lo) ≤ 2^(lo + 20dp) ≤ 2^(lo + 1700dp) = q/p^300; N₀·2^k ≤ (dH + 1)·M² ≤ p³, times p^128 ≤ p^256; 2·#D + N₀ ≤ p^32. Lib: Pr/Survey.lean `surveyor` (reserved in [n, n + 1)), `survey_uses` (≤ rent) | holds | none |
| 8.4 one layer | slots, gates | three needs in n, n + 1, n + 2; Lib: Pr/Layer.lean `staff` (Reserved n (n + 3)), `gates` (3·charge − 1), `sound`, `layer` (n + 3 ≤ p) | holds | C02 |
| 8.5 one step (headline) | x = E/r^4000; the four clauses | E and r^4000 are powers of two, so target·r^4000 = E; goal = 128rE + x ≤ (128r^4001 + 1)·x ≤ r^4002·x for r ≥ 129; risk(N, x) = (2N + 3)x ≤ (2τ + 3)x; L(budget + 1) > r^9991·x; H(budget + 1) > r^29991·x ≥ r^4002·x + r^10000(2τ + 3)x; C·2·budget ≤ 2τx/r⁹; C(tax + 1)·#(B × Z) ≤ τ(p + 1)·p·E·s^400/p^2000 ≤ x/(2r⁶). Lib: Pr/Step.lean `step`, hypotheses in the README's order | holds | none |
| 9.1 definitions | last = 0 | one phase, factor 1/4; Lib: Pr/Technique.lean `ratio`, `Strategy`; Pr/Tune.lean `complexity`, `Fits`, `Tuned`, `Armed` | holds | none |
| 9.2 iteration | First, Advance, Cycle | target·s^501 ≥ E·s^500 iff s ≥ r^4000; 50100·τ²·S ≤ M·S; (l + 1)k₀ ≤ 501·S·τ² ≤ 20·M·S; i < last: bar ≤ 2x and ⌊2x/r⁶⌋ ≤ ⌊x/r³⌋; last: x/4 + last·x/(4r³) + 2x/r⁶ ≤ x/2 | holds | none |
| 9.3 compression at one scale (headline) | n = 1 + 3·steps | n + 2 = 3 + 1503·S·(last + 1) ≤ 2^(M·S). Lib: Pr/Iteration.lean `finish`, `compressed` | holds | none |
| 9.4 the library's form | k = 0; order of parameters | no scale of dimension 0; taxes chosen after R, dS ≥ every tax. Lib: Pr/Tune.lean `armed` (rates from the stamp class, strategy at n = k + 1, M ≥ Θ⁸, then R, then dS ≥ peak of the taxes) | holds | none |
| 9.5 under meshes | — | the proof of `armed` uses the flat only to obtain the strategy; with the strategy as a hypothesis the rest is unchanged | holds as an implication | none |
| 10.2 indexing | window | fit asks abs exponent < aim + target; 3.4(i) discards ≥ aim + target. Lib: Pr/Index.lean `window`, `fit`, `stage`, `advance` (n < p, placement at fl(n)) | holds | none |
| 10.3–10.5 feedback at one scale (headline) | quota; precision; gate budget | n·rent + T² − T²/r^1000 + T²/r^1500 ≤ T² − T²/r^1100 (the quota of Part IV §9.1); 32rE − n ≥ 31rE ≥ 10rE; (E/H)·2^(2·10⁹·dp) ≤ E/J⁹ iff 2·10⁹·M·S ≤ S². Lib: Pr/Finale.lean `tasks`, `feedback` | holds | none |
| 11.1 feedback class (headline) | k = 0; the bound k ≥ 1 | Large_0 vacuous; Lib: Pr/FeedbackAPI.lean (k, 1 ≤ k, no flat of dimension k + 1 ⇒ Large k Feedback), Pr/Result.lean (the bound bound to `_`); equals Part IV §8.1 (F) word for word | holds | none |
| 11.2 under meshes (headline) | k = 0; is (M) satisfiable | vacuous at k = 0; the README says itself (11.3) that (M) is not shown to hold | holds as an implication | none |
| DecisionTreeComplexity §1.5 (planned) | depth against cost; n = 2 | tree v, then v, then w on the branch 0-then-1: depth 3, costs 1 and 2; 3 < 4 subtrees at depth below 2; time ≤ 1 everywhere forces a leaf or one node with two leaves | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1 | ArithmeticTensorProductFormulaPartIV §6.1 | yes, in Part IV's design on the board | yes: pages 2k·(P/q/T), scratch cells of q bits | that design is in its first round, not accepted |
| 1.2, 2.1, 2.2, 2.4 | ArithmeticTensorProductFormulaPartIV §9.1 | yes | yes: states of p^4096 bits, keys of p^512 bits, p^128 sizes, output after 8·m·q steps | — |
| 1.3, 1.4 | ArithmeticTensorProductFormulaPartIV §§2.1, 3.1, 3.3, 9.1, 1.1, 6.1 | yes | yes: 2.1(i), (ii), (v); rules 3, 4 and 11 of 3.3; the relations of 1.1 | — |
| 2.1, 2.2 | DecisionTreeComplexity §1.5 | no: planned addition; 1.5 is the next free id of Layer 1 on main | written out in the contracts; (a), (b), (c) are what 2.1 and 2.2 use | to be written as an addition at the package stage |
| 3.1–3.5 | ArithmeticTensorProductFormulaPartIV §§1.1, 2.1, 3.1, 6.1, 6.3 | yes | yes: 2.1(vi); coeff_g and g(υ, x) = Σ_j 2^j·coeff_g; e_net = E·s^400 | — |
| 3.2, 3.4, 3.5 | ArithmeticTensorProductFormulaPartVI §§1.2–1.4 | not readable | checked against Part VI's filed text §2 only | see Not verifiable |
| 4.1–4.3 | ArithmeticTensorProductFormulaPartIV §§2.2, 10.1, 10.2, 10.3 | yes | yes: 2.2(ii), (iv), (v); quotes; keys and tickets; sound forms, Offers | — |
| 4.1–4.3, 5.1 | ArithmeticTensorProductFormulaPartVI §§3.1–3.3, 3.5–3.7 | not readable | library's `Fair`, `Quote` agree with the README's use | see Not verifiable |
| 5.2 | BooleanCircuitsAndBitArithmetic §4.4 | yes, at its open head | yes: 4.4(ii), length m + 1 and bound 2^(m+1) − 1 | C03 |
| 6.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes | yes: (i), (iii), (v) | one label left as §2(b)(v), C01 |
| 6.1, 7.1–7.5 | ArithmeticTensorProductFormulaPartVI §§1.2–1.5, 2.3–2.7, 3.1–3.8 | not readable | — | see Not verifiable |
| 7.3, 8.1 | ArithmeticTensorProductFormulaPartIV §4.2(iv) | yes | yes: batched lookup | — |
| 8.3, 8.4, 8.5 | ArithmeticTensorProductFormulaPartIV §§2.1, 3.3, 9.1, 1.1, 10.3 | yes | yes: 2.1(iii); Offers | — |
| 8.5, 9.1, 9.4, 9.5, 11.1, 11.2 | ArithmeticTensorProductFormulaPartVI §§3.8, 7.1, 7.4 | not readable | library's `Sound`, `Strategy`, `Technique` agree with the README's use | see Not verifiable |
| 9.1, 9.2, 9.4, 9.5 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 6.3, 10.3 | yes | yes: Large_k as four nested eventualities; N before D, L, H and B after | — |
| 9.4 | ArithmeticTensorPricesPartII §8.4; ArithmeticTensorProductFormulaPartIII §2.1 | yes, both at their open heads | yes: dual-test prices and the wire pseudometric; flats and (F_d) | — |
| 10.3, 10.4, 10.5 | ArithmeticTensorProductFormulaPartIV §§2.1, 3.3, 6.1–6.4, 9.1, 9.4 | yes | yes: tasks with the quota clause; Deploy holds at every scale; Feedback | — |
| 11.1, 11.2 | ArithmeticTensorProductFormulaPartIV §§1.2(i), 8.1, 9.4 | yes | yes: 8.1 (F) is the statement of 11.1 | — |
| 11.2 | ArithmeticTensorProductFormulaPartV §6.1 | not readable | — | see Not verifiable |

## Checks of direction and of sections

The dependency check places the roadmap after BooleanCircuitsAndBitArithmetic and reports "depcheck: 80 roadmaps, 294 edges, 0 problem(s)": no UPWARD and no CYCLE line. It draws no edge to Parts IV, V and VI, which are not in the merge order.

The section check reports 111 lines, all UNRESOLVED and none of the kinds CYCLE, HELD, NO-NEEDS or UNSECTIONED: 109 read "no roadmap has that name" for ArithmeticTensorProductFormulaPartIV, PartV and PartVI, and 2 read "DecisionTreeComplexity §1.5: mentioned in the README, never defined". It read BooleanCircuitsAndBitArithmetic, ArithmeticTensorPricesPartII and ArithmeticTensorProductFormulaPartIII at the heads of their open pull requests. No edit of this README clears these lines: they clear when the three parts exist as roadmaps and the addition is written.

Duplication audit. I searched the roadmaps on main and the open roadmaps, by object, for query trees, decision trees with values in a set, branching programs, signed digits, balance certificates and prepared networks: only BooleanCircuitsAndBitArithmetic has signed digits (cited, not restated), the one "branching program" on main is algebraic, and nothing else matches. No other open roadmap or board package adds a section 1.5 to DecisionTreeComplexity. The pinned Tau Ceti has `TauCeti.DecisionTree`, `eval` and `depth` (Boolean outputs on Fin n), which the README cites as the special case and does not restate. Mathlib names opened at the pin: `Finset.prod_univ_sum`, `Fintype.sum_prod_type`, `Fintype.prod_sum_type`, `Function.extend` and `Function.Injective.extend_apply` (Logic/Function/Basic.lean), `Function.Embedding.nonempty_of_card_le` (Data/Fintype/EquivFin.lean), `Nat.clog` with `Nat.clog_of_right_le_one` (Data/Nat/Log.lean), `Nat.card_fun`.

Overlap check: read BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalization, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, CommunicationComplexity, ComparisonSortingAndSelection, ArithmeticTensorPrices; signed digits are owned by BooleanCircuitsAndBitArithmetic §4.4, dual-test prices by ArithmeticTensorPricesPartII §8.4, flats by ArithmeticTensorProductFormulaPartIII §2.1, comparison trees by ComparisonSortingAndSelection (a different object, as the Scope says); nothing else shared.

Source independence: 24 passages compared with 3 sources (19 library files at their declarations, ATG Lemma 9.2, Lemma 10.1, Section 15.3 with display (15.2), OAI26 Theorem 13.1 and Lemma 13.3), none shared beyond formulas and a nine-word statement of the two errors that the mathematics forces; largest share OAI26lib, 115 of 126 file and number locators; contents compared with OAI26lib: it is a folder of modules with no table of contents, and the layers group its files by subject, not in an order it prints: independent.

Research link: the feedback class is the counterpart of the compression lemma of OpenAI, *Arithmetic tensor geometry* (2026), Lemma 10.1, and one of four inputs of that collection's induction giving flats over ℚ in every dimension, which its formal proofs about elliptic L-functions and Tate–Shafarevich groups take as given; README Summary, Layer 12 and ATG Lemma 10.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics, since every headline (1.4, 8.5, 9.3, 10.5, 11.1) is a declaration of the OpenAI library's Press folder, opened here, and the manuscripts are unrefereed preprints. Field: mathematics. Personal mathematics: the sources' author is OpenAI; no match with the pull request's author. Fit: rests on DecisionTreeComplexity and BooleanCircuitsAndBitArithmetic.

## Verified sound

- Sampled sections (15 of 15): 1.3, 2.2, 2.3, 4.3, 5.1, 5.2, 7.4, 7.5, 8.4, 8.5, 9.1, 9.3, 9.4, 9.5 and 10.2 agree with the library files at their locators, in statement and hypotheses (rows above). No locator was flagged as unverified by the author.
- Constants of the Conventions opened in the library: charge (`toll c 10⁹` = (E/H)·2^(10⁹·dp)), rent, fl, aim, qual, hi, bl, rad, a word of p^128 bits, cap, goal, target.
- Layer 12: ATG Lemma 9.2 (p. 37), Lemma 10.1 (p. 39, with X₀ = C_S·S, N ≤ a·log h and the two errors), Lemma 11.1 (p. 51), Section 15.3 (p. 71), display (15.2) (p. 72); OAI26 Theorem 13.1 and Lemma 13.3 found at the places given (ATG lines 1837, 1930–1958, 2578, 3609; OAI26 lines 2918, 3177).
- 11.3: the instance of the feedback class (Pr/Result.lean, the bound on k unused), the instance of the strategy class from the mesh and law classes (Pr/Geo/Strategy.lean), the instance of the stamp class (Stamp.lean) and of the deployment class (Deploy/Result.lean) are where the README says.
- Every Check of Layers 1–11 and of the planned §1.5 was evaluated and is true (32 Checks in the layers and 2 in the planned section); each tests something a wrong variant fails.
- Every `*Needs:*` line read (45 sections); no cycle among them, no forward reference, no citation of a later roadmap on a Needs line.
- No machine path, pull-request number, LaTeX delimiter or `set_option` in the README, the plan or the manifest. The design has no Lean file, so nothing was elaborated: this lane does not elaborate.
- Downstream use: the feedback class (11.1, consumed by ArithmeticTensorProductFormulaPartIX), 7 clauses: strategy class → ArithmeticTensorProductFormulaPartVI §3.8 (not readable; library `Technique` opened); stamp class → ArithmeticTensorProductFormulaPartIV §10.3; deployment class → ArithmeticTensorProductFormulaPartIV §9.4; k ≥ 1 → stated; no flat on ℝ^(k+1) → ArithmeticTensorProductFormulaPartIII §2.1 with ArithmeticTensorPricesPartII §8.4; Large_k → ArithmeticTensorProductFormulaPartIV §1.2; Feedback → ArithmeticTensorProductFormulaPartIV §6.4.
- Downstream use: composition of runs (1.4), 4 clauses: Run and Advance → 1.3; l > 0 → stated; n + l ≤ p → ArithmeticTensorProductFormulaPartIV §1.1; the eleven clauses → 1.3 with 1.1 and 1.2.
- Downstream use: the form under meshes (11.2), 4 clauses: (M) → ArithmeticTensorProductFormulaPartVI §7.1 (not readable); meshes → ArithmeticTensorProductFormulaPartV §6.1 (not readable); stamp and deployment classes → ArithmeticTensorProductFormulaPartIV §§10.3 and 9.4; Feedback at Large_k → as above.
- Filed text: 12 sections compared; departures: R01. The four filed layers are twelve here, one for each filed section; every filed statement, status and route is carried, and the citations of Parts IV–VI follow those parts' designs by the table in the author's report. Beyond the filed text: 1.1(ii), 9.3, 10.5, the Checks and the by-hand inequalities, all true.

## Not verifiable

- The designs of ArithmeticTensorProductFormulaPartV and ArithmeticTensorProductFormulaPartVI are not in the board checkout I was given, and no branch I could read holds them. So the ids cited from them (Part VI §§1.1–1.5, 2.3–2.7, 3.1–3.8, 7.1, 7.4 and its Layer 8; Part V §§1.3(vi), 2.3(e), 6.1, 6.4(e)) are not confirmed to exist or to state what is used. I compared the content with those parts' filed texts and with the library (`Fair`, `Quote`, `Sound`, `Strategy`, `Technique`, the deck of (n + lo + 1)·2^k mixers, the statement of (M)), and found no disagreement.
- ArithmeticTensorProductFormulaPartIV was read in its design as submitted for its first review. Its ids can still change.
- ArithmeticTensorProductFormulaPartIX has no design; its §2 is cited in 11.3 by the labels of its filed text.
- The proofs beneath the T2 statements (3.5, 4.3, 5.1, 8.2, 8.3, 10.2, 10.3) were read at their statements and main steps, as the README says of itself; the library was not built.
- Automatic checks set aside as false positives: none. The unresolved lines of the section check are true of the tree as it is.

## Source issues

- none

## For the human reviewers

- Order: this design cites Parts IV, V and VI at the ids of designs still under review (Part IV first round; Part V returned for changes; Part VI not readable here). It should enter the merge order after all three, and its citations re-resolved then.
- Ownership: the filed texts of Parts VI (§1) and VII (§11(ii)) both state the press under meshes; this design takes it and says Part VI's design gives it up. Confirm when Part VI's design is reviewed.
- Content: by the README's own 11.3, the headline 11.1 holds vacuously once Part IX §2(c) is proved, and the hypothesis (M) of 11.2 is not known to hold. Both are as filed.
- Licence: the manifest records the three sources as `author-page`; they are files of the openai/math repository under Apache-2.0, as its `version_note` says.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b0b320de4bf0e1eb86fd7305acbb362a246b6094", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartVII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
