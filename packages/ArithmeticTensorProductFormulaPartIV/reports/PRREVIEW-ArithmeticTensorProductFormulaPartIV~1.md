# Review of ArithmeticTensorProductFormulaPartIV (pull request #8033 at 20ddbb3)
**Verdict:** accepted

**Summary.** Accepted: no finding. The four headlines (the cut of a balance certificate, the mirror network sorting records through a key, exact deployment, the stamp class) and the fifteen sampled sections say what the cited library files state. Every Check recomputed holds, and the Lean file elaborates with `sorry` as its only warning. There are three small corrections: a section-number collision in RegretMinimizationAndEquilibria with another open pull request, two sentences of the description, and a supplier count in the Summary. There are no format notes. One licence question is left for the human reviewers.

## C01 — RegretMinimizationAndEquilibria §2.3 is added by two open pull requests

The open pull request that adds ArithmeticTensorProductFormulaPartVI adds a different §2.3, "Multiplicative weights against best responses", at the end of the same layer of RegretMinimizationAndEquilibria. This pull request adds "Balanced splits by multiplicative weights" under the same id. The second to merge renumbers its addition and its citations. Both descriptions order that pull request first, so this addition would become §2.4. This README's citations of RegretMinimizationAndEquilibria §2.3 would then follow it: Conventions (line 31), the remark of 9.2 (line 625), Scope (lines 808 and 817) and the supplier contracts (line 885).

## C02 — Two sentences of the pull request's description do not describe the change

The sentence "ArithmeticTensorProductFormulaPartIV serves three results that the OpenAI collection's formal assemblies reach from named inputs:" ends in a colon, and nothing follows it. It could name the three results as the README's Summary does: zeros on Re s = 1 (ZerosOfEllipticLFunctions), rank equal to the order of vanishing (RankAndOrderOfVanishing), and finite Tate–Shafarevich groups (TateShafarevichFiniteness).

The closing clause of the description's Validation paragraph, which says that the pull request changes no file outside this roadmap's folder, is also wrong as written. A reader relies on that clause to know whether other roadmaps are touched, and this pull request changes three files outside the folder: the two supplier READMEs and the `Suggested.lean` of RegretMinimizationAndEquilibria. Saying that nothing outside the folder changes "apart from the supplier additions to ArithmeticTensorPrices and RegretMinimizationAndEquilibria" would make it true.

## C03 — The Summary undercounts the suppliers

"It rests on five roadmaps" (line 13) names BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, ArithmeticTensorPrices and ArithmeticTensorProductFormulaPartIII. However, 4.1 also needs ComparisonSortingAndSelection §§4.1 and 4.2 (stages of comparators and the zero–one principle). Either name it, or write "mainly on five roadmaps".

## Verified sound

| statement | instances tried | roadmap side | library / source / computed side | result | change |
| --- | --- | --- | --- | --- | --- |
| 1.1 Scales | free values at their lower bounds; dS ≥ g | derived inequalities follow; P = 2^(h+10000dp−4S), q = 2^(dH−20dp) | S ≥ dS² ≥ g·dS; h ≥ 2^S ≥ S⁵ ≥ g·S⁴ (S ≥ 23); Scale.lean has the same 27 fields | holds | none |
| 1.2 Largeness | Q = [R0 ≥ M²]; k = 0 | Large_k(Q) holds; no uniform bound; Large_0(False) holds | M > max(B,g,k), R0 = gM < M²; exists_scale takes 1 ≤ k | holds | none |
| 2.1 Closeness | (v) at m = n = r = 1; (ii) with 3 × 1/4 | strictness needed; 3/4 is 0-close and not 2-close | \|−1−2d\| ≥ 1 > 1/2; \|3/4−4d\| ≥ 3/4 > 1/4; Near.lean (sum, trans, far) | holds | none |
| 2.2(i) cut, headline | tests [l > b], c = −(z+m); [l ≤ b < u], c = z+Lm | Σf ≈_z truncated sum | admissible since L(b+1) ≥ z+m, H(b+1) ≥ z+Lm; Balance.cut identical | holds | none |
| 2.2 Checks | f = 1 at lo = 5; pair (1,−1), lo = (0,1) | m ≥ 5, z = 0 at b = 4; least mass 2 | 2^(c+5) ≤ 2^(c+m); Σ2^l\|F_l\| = 3 ≤ 2^2; mass 0 would give 0 ≈_1 1 | holds | none |
| 3.3 Cost rules | the eleven constants | 64(1+\|α\|)(wβ+wα); 65536\|ι\|; 16n; 2048; 65536; 65536(1+clog m); 1024·width | Gates.truth, prod_sign, addN/ltN/subN, mulNat, qrNat, svalue, Ready: equal | holds | none |
| 3.3 routes | (8) a,b ≥ 1; (11) option step | ≤ 6ab; ≤ 4w − 2 | ab+(b−1)(5a−3) ≤ 6ab; (f∧v)∨(¬f∧z) with ¬f∧z shared: 3 gates | holds | none |
| 4.1(i), headline | Lean defs run: h = 0..5; all 0–1 inputs h ≤ 3; 3000 for h = 4; keyed records with ties | 0,1,3,6,10,15 layers; output a permutation, keys monotone | all sorted; [1,0,1,0] → [0,0,1,1]; empty relation [0,1,2,3] → [3,2,1,0]; Pass.lean perm, sorted | holds | none |
| 5.1 Paid functions | negative cost; wire on Y×Y | only f = 0; wire paid at ‖p−q‖⌈log₂\|Y\|⌉ | induction through mono, mul, wires, mix, place; Paid.lean has the eight constructors as stated | holds | none |
| 5.2 Soundness | wire on 3 and 4 letters | ‖p−q‖·2 ln 2 ≈ 1.386‖p−q‖ | exact price ‖p−q‖ ln 3 ≈ 1.099; equal at 4; Barrier/Sound.lean bound | holds | none |
| 6.2 Commands, plans | empty plan; exponents e, e+1 | value 0; doubling | FeedbackSpec.lean Cmd, Plan: b ≤ E/J^6, Gates(cmd, E/J^6), exponent in ℤ(r³E) | holds | none |
| 6.4 Check | flags [j ≥ 10rE] | g ≡ 0 mod 2^(10rE) | pin injective forces ≥ 1 row, so every j < 10rE term is 0 | holds | none |
| 7.1 Fast functions | k = 1 partition | two halves at ±e_0 | SpeedSpec.lean: a, b ≤ T^100000, exponent in ℤ(E s^300), ℓ Checks at E s^300/H | holds | none |
| 7.2 Rails | return rail, \|A\| = 2^n | paid at 2kn | k wires at distance 2, each 2n; pole = ±e_i (TripSpec pole) | holds | none |
| 7.3 Speed | worker ≡ 1 | f = 1 (a = b = 0, ℓ ≡ 1), d = 0 | clauses r⁵E, 2^(E s^400), 2kE − E/r^100 as in TripSpec Speed | holds | none |
| 7.4 Trip | d = ret | 2kn exceeds 2kE − E/r^500 | 2kE/r^900 < E/r^500 as 2k < r^400; divisions exact (E a power of 2 above r^900) | holds | none |
| 8.1 Four classes | k = 0; k ≥ 2 meeting | Large_0(False); Large_k(False) gives a scale | FeedbackAPI 1 ≤ k; Speed/Diag/Barrier 2 ≤ k (Goal.lean); diagonalAPI holds at every scale | holds | none |
| 9.1 Tasks | size-0 job; double use of a page | reads one chunk; uses 2 | TaskSpec: eval at arity size+1, 8·m·q steps, uses with multiplicity, quota T² − T²/r^1100 | holds | none |
| 9.2 Balanced split | h = 2, one σ, one column, 3 jobs | x = (0,0,1) | totals 4/4, 6/6, 7 < 9; per-σ raises sum to 4; Ballot total_le, discrepancy | holds | none |
| 9.2 inequalities | h = 2 | h² ln(1+1/h) ≥ h−2; h² ln(1−1/h) ≥ −(h+2) | 1.62 ≥ 0; −2.77 ≥ −4; library: h²/(h+1) ≥ h−2, −h²/(h−1) ≥ −(h+2) | holds | none |
| 9.3 Lookups | d = (5,7), a = (1), v = (5) and (7) | wrong claim fails; one call passes | records at address 1 disagree; dst = id, tgt = src for v = (7) | holds | none |
| 9.4 Deploy, headline | every scale; k = 0 | Deploy(c) for all c | Result.lean deploy, deployAPI by of_forall; worker fixed, plan per task | holds | none |
| 10.1 Markets, quotes | two sites with one marked wire; marked demand | no market; quote 0 | P = first site breaks connectivity; ω·d_p ≤ ω·y; StampSpec Market, Quote | holds | none |
| 10.3 Sound forms, stamp class headline | empty request | one key, ticket 1, mass 0 | Bal by 2.2(iv); test ≤ 2(\|A\|+3)(1+w+b) ≤ hw for B ≥ 2\|A\|+6; ∀M ∃N ∀D,L,H ∃B as Stamp.API | holds | none |
| Summary, line 13 (C03) | suppliers of 4.1 | five roadmaps | 4.1 Needs ComparisonSortingAndSelection §§4.1–4.2: six | count wrong | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ArithmeticTensorPrices §3.1 | main | yes | third bullet: real case with g ∈ ℤ |
| 2.1 | ArithmeticTensorPrices §3.6 | this pull request | yes | (a)–(e) give (ii)–(vi); routes rechecked |
| 3.1 | BooleanCircuitsAndBitArithmetic §1.5 | open head | yes | derivations; first bullet bridges to circuits |
| 3.1 | BooleanCircuitsAndBitArithmetic §4.3 | open head | yes | offset code on ⌈log₂(2m+1)⌉ bits |
| 3.1, 3.3 | BooleanCircuitsAndBitArithmetic §§7.2, 7.3 | open head | yes | tests ≤ w gates; option code (1, e(y)), (0, 0^w) |
| 3.3 | BooleanCircuitsAndBitArithmetic §§1.1, 1.2, 1.4 | open head | yes | circuits, subfunctions, juxtaposition |
| 3.3 | BooleanCircuitsAndBitArithmetic §§5.1–5.3 | open head | yes | 5n−3, 5n−3, 4n−3 |
| 3.3 | BooleanCircuitsAndBitArithmetic §§6.1, 6.2 | open head | yes | ab+(b−1)(5a−3); 8n²+5n−1 with x/0 = 0 |
| 4.1 | BooleanCircuitsAndBitArithmetic §8.3 | open head | yes | sorts every cyclic rotation of up-then-down input |
| 4.1 | BooleanCircuitsAndBitArithmetic §8.4 | open head | yes | mirror form sorts every linear order |
| 4.1 | ComparisonSortingAndSelection §§4.1, 4.2 | main | yes | permutation of outputs; zero–one principle |
| 4.2 | BooleanCircuitsAndBitArithmetic §§1.2, 7.3, 8.4 | open head | yes | subfunctions; option code; h(h+1)2^h/4 comparators |
| 4.2 | BooleanCircuitsAndBitArithmetic §§9.2, 9.3, 10.1 | open head | yes | counts recomputed: k+7+6wα+8h+4wβ; 16h+5; Z₁+Z₂ |
| 5.1 | ArithmeticTensorProductFormula §3.1 | open head | yes | views, push-forward, pull-back, atoms |
| 5.2 | ArithmeticTensorProductFormula §§2.2, 2.3 | open head | yes | layouts; exact prices in nats; wire value ‖a−b‖ ln q |
| 6.4 | BooleanCircuitsAndBitArithmetic §5.3 | open head | yes | used by the Check only, as said |
| 8.1 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes | (F_d): a flat over ℚ on ℝ^d |
| 9.3, 9.4 | BooleanCircuitsAndBitArithmetic §10.4 | open head | yes | form without the tag |
| 10.1, 10.4 | ArithmeticTensorPricesPartII §8.4 | open head | yes | d_p; (a) triangle bound; (b) separation |
| 10.4 | ArithmeticTensorPrices §1.3 | main | yes | (a) sup-norm transference |
| 10.4 | BooleanCircuitsAndBitArithmetic §4.4 | open head | yes | (i) signed digits |

- Source locators checked against the text: 15 sampled sections against 29 OAI26lib files at commit 25d68c0 (Scale, Near, Balance, Wire/Deck, Basic, Nat, Arith, Int, Bus, Sign, CheckSpec, Sort/Pass, Paid, View/Defs, FeedbackSpec, SpeedSpec, TripSpec, Goal, Press/FeedbackAPI, Press/Result, Euc/Frame, Diag/Close, Barrier, Barrier/Sound, TaskSpec, Deploy/Ballot, Deploy/Result, StampSpec, Proof). Also 12 ATG locators, with printed pages read from the running heads (all correct).
- Library declarations opened at the pins: Mathlib `Tuple.sort`, `Tuple.eq_sort_iff` (Data/Fin/Tuple/Sort.lean), `Nat.clog`, `Nat.le_pow_clog` (Data/Nat/Log.lean), `IsStable`, `SignType`, `Filter.atTop`, `Filter.Eventually.and`, `Filter.Eventually.mono`; Lean core `Nat.xor_lt_two_pow`; Tau Ceti `TauCeti.ComparatorNetwork` (Combinatorics/ComparatorNetwork/Basic.lean). The pinned Tau Ceti has no Boolean circuits and no tensor prices, so the docstring's "not statable" for 9.4 and 10.4 holds.
- Cross-roadmap citations resolved: 38 Needs citations (table above). The forward pointers ArithmeticTensorProductFormulaPartVII §11.1, PartVIII §14.2 and PartVI §§2.5, 3.1, 3.8, 7.1 exist at their design or open heads, and PartV §§8(b), 10 and PartIX §§1, 2(a) exist in their filed texts.
- Automatic checks and elaboration: every check passed at this head; my own runs give dependency check "84 roadmaps, 336 edges, 0 problem(s)" and section check "0 finding(s)". Elaboration: `lake env lean` on `Suggested.lean`: two warnings, both `sorry` (lines 72, 119). `#check @name` for all 9 declarations in a separate copy of the file: each type matches its README statement, and no binder was lost. One-tactic probe: neither theorem closes in one tactic; the definitions have real bodies.
- Downstream use: deployment class (9.4), 7 clauses: scale → 1.1; Large_k → 1.2; taggable worker → 6.1(b), 3.2, 3.1, BooleanCircuitsAndBitArithmetic §1.5; task → 9.1; gate counts on records → 3.1, BooleanCircuitsAndBitArithmetic §§7.2–7.3; plan → 6.2; exact equality → 9.1(c), 6.2(c).
- Downstream use: stamp class (10.3(f), 10.4), 7 clauses: market → 10.1(a); request and ask → 10.1(b); quote → 10.1(c), ArithmeticTensorPricesPartII §8.4; keys, loads, tickets → 10.2; balance → 2.2; gate counts → 3.1, BooleanCircuitsAndBitArithmetic §4.3; order of quantifiers N, then D, L, H, then B → 10.3(f).
- Downstream use: the four classes and their meeting (8.1, assembled by ArithmeticTensorProductFormulaPartIX §2(a)), 6 clauses: (F_d) → ArithmeticTensorProductFormulaPartIII §2.1; Large_k → 1.2(i)–(ii); Feedback → 6.4; Speed → 7.3; Trip → 7.4; the step (F_k) ⇒ (F_(k+1)) for k ≥ 2 → 8.1. None is statable at the pins (no circuits, no tensor prices), as the docstring says.
- Filed text: 10 sections compared (§§1–10 of board issue 40862, with its preamble and end goal); departures: none.

Overlap check: I read the scope of BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormulaPartVI, NoPatchRuleByDiagonalizationPartIV, NoPatchRuleByDiagonalizationPartV, ArithmeticTensorProductFormulaPartIII, ComparisonSortingAndSelection and ArithmeticTensorPrices.
- The mirror form and its sorting belong to BooleanCircuitsAndBitArithmetic §8.4; 4.1 cites it and states only the layered form on records.
- P-closeness belongs to ArithmeticTensorPrices §§3.1 and 3.6; 2.1 cites them.
- The markets of ArithmeticTensorProductFormulaPartVI §3.1 and of 10.1 are distinct library objects, compared in Scope; I checked the comparison both ways.
- RegretMinimizationAndEquilibria §2.3 is added by two pull requests (C01).
- NoPatchRuleByDiagonalization Parts IV and V share no object.
- A search of the open roadmap pull requests and main for balance certificates, permutation calls and taggable workers finds them only here.

Source independence: 24 passages compared with 2 sources (OAI26lib, ATG). The longest shared run is 5 words ("tails of an exact sum", a mathematical phrase). The largest share is OAI26lib, 28 of 40 locators. Contents were compared with ATG's table of contents (Sections 5–13) and the library's module layout: independent. The layers follow their Needs lines, and no run maps onto ATG's sections.

Research link: Layers 6–10 state the objects, the four classes and two inputs of the induction on the dimension of a flat in OpenAI, Arithmetic tensor geometry (2026), Sections 9–11 (Theorem 9.1, Lemma 10.1), and in its Lean library HeckeWeil/Flats. Layer 4's network is Batcher's bitonic sorter. This rests on the README and on the ATG and library files read.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics, and importance and fit. All four headlines and the central notions are in openai/math HeckeWeil/Flats (Balance.cut, Sort/Pass sorted, Deploy/Result deploy, the Stamp API instance), which is built on tensor geometry. Field: mathematics. Sources by OpenAI; the pull request's author matches none.

## Not verifiable

- Whether the OAI26lib terms the README calls proved (Barrier/Sound bound, Deploy/Result deployAPI, the Stamp API instance) are free of `sorry` and extra axioms: not built. The README rests nothing on it (Conventions).
- The library steps behind the T2 routes of 9.4 and 10.4 (Deploy/Blocks, Script, Divide, Pack, Layout; Stamp/Buy, Grid, Template, Lattice, Series): read only by statement, as the README's status says.

## Source issues

- none

## For the human reviewers

- Licence: `Close`, `HasBalance`, `partner` and the layered network of `Suggested.lean` follow OAI26lib's `Near`, `Balance`, `Bitonic.Pass.peer` and `network` closely, under other names. These are in openai/math, Apache-2.0: HeckeWeil/Flats/Near.lean, Balance.lean, Sort/Pass.lean.
