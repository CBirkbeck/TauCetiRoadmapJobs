# Review of ArithmeticTensorProductFormulaPartIV (pull request #8033 at 20ddbb3)
**Verdict:** accepted

**Summary.** Accepted: no finding. The head is the one the previous review read, and an independent second pass over every section reaches the same result: the four headlines (the cut of a balance certificate, the mirror network sorting records through a key, exact deployment, the stamp class) and the fifteen sampled sections say what the cited library files state, every Check recomputed holds, and the Lean file elaborates with `sorry` as its only warning. The previous review had no finding; its three small corrections still stand, since nothing changed: a section-number collision in RegretMinimizationAndEquilibria with another open pull request, two sentences of the description, and a supplier count in the Summary. There are no format notes. One licence question is left for the human reviewers.

## C01 — RegretMinimizationAndEquilibria §2.3 is added by two open pull requests

The open pull request that adds ArithmeticTensorProductFormulaPartVI adds a different §2.3, "Multiplicative weights against best responses", at the end of Layer 2 of RegretMinimizationAndEquilibria; this pull request adds "Balanced splits by multiplicative weights" under the same id. The second to merge renumbers its addition and its citations. Both descriptions order that pull request first, so this addition would become §2.4, and this README's citations of RegretMinimizationAndEquilibria §2.3 follow it: Conventions (line 31), the remark of 9.2 (line 625), Scope (lines 808 and 817) and the supplier contracts (line 885). Raised in the previous review; unchanged.

## C02 — Two sentences of the pull request's description do not describe the change

The sentence "ArithmeticTensorProductFormulaPartIV serves three results that the OpenAI collection's formal assemblies reach from named inputs:" ends in a colon and nothing follows it. It could name the three results as the README's Summary does: zeros on Re s = 1 (ZerosOfEllipticLFunctions), rank equal to the order of vanishing (RankAndOrderOfVanishing), and finite Tate–Shafarevich groups (TateShafarevichFiniteness).

The closing clause of the Validation paragraph says that no path outside the folder changes, while the pull request changes three files outside it: the READMEs of ArithmeticTensorPrices and RegretMinimizationAndEquilibria and the `Suggested.lean` of the latter. A reader relies on that clause to know whether other roadmaps are touched. "Nothing outside the folder changes apart from the supplier additions to ArithmeticTensorPrices and RegretMinimizationAndEquilibria" would be true. Raised in the previous review; unchanged.

## C03 — The Summary undercounts the suppliers

"It rests on five roadmaps" (line 13) names BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, ArithmeticTensorPrices and ArithmeticTensorProductFormulaPartIII, but 4.1 also needs ComparisonSortingAndSelection §§4.1 and 4.2 (stages of comparators and the zero–one principle), as its own Needs line and the supplier contracts say. Either name it, or write "mainly on five roadmaps". Raised in the previous review; unchanged.

## Verified sound

| statement | instances tried | roadmap side | library / source / computed side | result | change |
| --- | --- | --- | --- | --- | --- |
| 1.1 Scales | free values at lower bounds; exponents of P, q, P/q/T | five derived inequalities follow; P = 2^(h+10000dp−4S), q = 2^(dH−20dp) | S ≥ dS² ≥ g·dS; S² ≥ gMS as S ≥ g³M; 2^S ≥ S⁵ ≥ gS⁴; Scale.lean has the same 27 fields | holds | none |
| 1.2 Largeness | Q = [R0 ≥ M²]; k = 0 | Large_k(Q) holds, no uniform bound; Large_0(false) holds | M > max(B,g,k), R0 = gM gives B ≤ R0 < M²; Scale.Large four nested atTop; exists_scale takes 1 ≤ k | holds | none |
| 2.1 Closeness | (ii) 3 × 1/4; (iii) i < 0; (v) at m = n = 1; (vi) both signs of i | 3/4 is 0-close, not 2-close; 0 not 1-close to 1 | \|3/4 − 4d\| ≥ 3/4 > 1/4; \|−1 − 2d\| ≥ 1 > 1/2; errors 2^(i−z), 2^(m−\|i\|); Near.lean sum, shift, trans, far | holds | none |
| 2.2(i) cut, headline | tests [l > b] at c = −(z+m); [l ≤ b < u] at c = z+Lm; L = H = 0 | Σf ≈_z truncated sum | admissible as L(b+1) ≥ z+m, H(b+1) ≥ z+Lm; L = 0 forces z = m = 0; Balance.cut identical | holds | none |
| 2.2 (iii), (vii), Checks | f = 1 at lo = 5; pair (1,−1), lo = (0,1); 1/2 | m ≥ 5, z = 0 at b = 4; least mass 2; mass m iff Lm ≥ 1 | 2^5 ≤ 2^m; 1 + 2 = 3 ≤ 2^2; mass 0 would give 0 ≈_1 1, false; pair test at c + L·l | holds | none |
| 2.2 Remark (tables) | certificate to table and back | row exponents L·l − m, column H·u − L·m; converse costs ⌈log₂\|R\|⌉ | \|F_l\| ≤ 2^(m−Ll) from the weighted sum; Σ_l 2^(Ll)\|F_l\| ≤ \|R\|·2^m; ArithmeticTensorPrices §6.1 conditions met | holds | none |
| 3.2 Sign sums, calls, tagged | n = w = 1; t = 0; constants 2 and 1/2 | 2 valid of 4 triples; Tagged = Checks; 2 is a sign sum, 1/2 not | n!·2^(nw) = 2; one empty tuple; b = 1, s ≡ +1; CheckSpec.lean Checks, Call.Valid, Tagged identical | holds | none |
| 3.3 routes | (6) signs (0,−1), (−1,−1); (8) a, b ≥ 1; (10) m = 1, 2, 3; (11) option step | codes (0,0), (1,0); ≤ 6ab; w ≤ ⌈log₂ m⌉ + 2; ≤ 4w − 2 | flag masks xor; 3 ≤ 3b + 5a; clog 3, 5, 7 = 2, 3, 3; (4w−2) + 3 ≤ 4(w+1) − 2 | holds | none |
| 4.1(i), headline | Lean defs evaluated h = 2, 3; all 0–1 inputs h ≤ 4; 300 keyed inputs with ties, h ≤ 5; empty and random relations | 0, 1, 3, 6, 10 layers; output a rearrangement, keys nondecreasing | [1,0,1,0] → [0,0,1,1]; empty relation [0,1,2,3] → [3,2,1,0]; all runs sorted and permutations; Pass.lean perm, sorted | holds | none |
| 4.2 Sorting, fill, lookup | counts from the cited sections; keys (1,0,1); fill; lookup | k+7+6wα+8h+4wβ; 16h+5; 8wι+24h+8wα+14 | (k+1)+2wα+4h+2+4(1+wα+h+wβ); 8(2h+1)−3; Z₁+Z₂ summed; σ = (1,0,2); Reorder, Batch constants equal | holds | none |
| 5.1 Paid functions | negative cost; wire on Y × Y; \|Y\| = 1 | only f = 0; wire paid at ‖p−q‖⌈log₂\|Y\|⌉ | induction through all eight rules; [y=z][z=y′] seen at p and q; Paid.lean constructors as stated, comap s ≤ W | holds | none |
| 5.2 Soundness | f = 0; wire on 3 and 4 letters | −∞ ≤ any cost; 2 ln 2 ≈ 1.386 against ln 3 ≈ 1.099 | law 1 of ArithmeticTensorProductFormula §2.3; equal at 4 letters; Barrier/Sound.lean bound | holds | none |
| 6.1 Pages, workers | constants; fetch at a = n_ex | n_pg, n_ex, n_sc, n_set, C_w, w_top; u(π, 0) | FeedbackSpec.lean pageCount, extFill, innerFill, settingLen, workerCost, topWidth, Taggable, fetch: equal | holds | none |
| 6.2 Commands, plans | empty plan; exponents e, e + 1 | value 0; doubling | Cmd.eval = 2^e·Σ_u Π_t w; Plan: bits ≤ E/J^6, Gates(cmd, E/J^6), exponent in ℤ(r³E) | holds | none |
| 6.4 Check | flags [j ≥ 10rE] | g ≡ 0 mod 2^(10rE) | pin injective from a nonempty set, so ≥ 1 row and every low coefficient is 0; 4w − 3 ≤ h² as w ≤ 2h | holds | none |
| 7.3 Acceleration | worker ≡ 1 | f = 1 (a = b = 0, ℓ ≡ 1), d = 0 | T/H ≥ 1 as dT ≥ dH; TripSpec.lean Speed: r⁵E, 2^(E s^400), 2kE − E/r^100 | holds | none |
| 7.4 Trip | d = ret | 2kn exceeds 2kE − E/r^500 | 2kE/r^900 < E/r^500 as 2k < r^400; TripSpec.lean Trip equal | holds | none |
| 8.1 Four classes | k = 0; meeting at k ≥ 2 | Large_0(false) holds; Large_k(false) gives a scale | FeedbackAPI 1 ≤ k; Speed, Diagonal, Barrier 2 ≤ k (Goal.lean); diagonalAPI by of_forall at every scale | holds | none |
| 9.2 Balanced split | h = 2, one σ, one column, 3 jobs; cap; both logarithm bounds | x = (0, 0, 1); totals 4/4, 6/6, 7 < 9 | rises sum to 4 per σ; capped total ≤ uncapped; h − 1/2 ≥ h − 2; −h − 1 ≥ −(h+2); Ballot.lean total_le, discrepancy | holds | none |
| 9.3 Lookups by a call | d = (5,7), a = (1), v = (5) and (7); test of tgt alone | wrong claim fails every valid call; one call passes | records (1,7), (1,5) share an address; dst = id for v = (7); LoadTag.lean test_iff, verify_iff, 2^50(1+n)(1+w) | holds | none |
| 9.4 Deploy, headline | every scale; step 4 bound | Deploy(c) for all c; 2\|Σ\|(\|C\|+C_t) < 2^(10h) | 2^(2h)·2·2^(2h) = 2^(4h+1); Deploy/Result.lean deploy, deployAPI by of_forall; plan per task | holds | none |
| 10.1 Markets, quotes | two sites, one marked wire; marked demand; paid demand | no market; quote 0; quote γ | "first site" breaks connectedness; ω·d_p ≤ ω·y = μ·y; d_p ≤ γ; StampSpec.lean Market, Request, Quote equal | holds | none |
| 10.3, 10.4 Stamp class, headline | empty request; quantifier order | one key, ticket 1, mass 0; N, then D, L, H, then B | 1 ∈ 2^0·ℤ; test ≤ 2(\|A\|+3)(1+w+b) ≤ hw at B ≥ 2\|A\|+6; Stamp.API and its instance with Laws.hwAssembled | holds | none |
| ArithmeticTensorPrices §3.6 (addition) | (a)–(e) derived; three Checks | losses ⌈log₂\|I\|⌉, \|i\|, k; strict R < min(P,Q) | P + i ≥ P′; 2^(−P) + 2^(−Q) ≤ 2^(−R); real part of −1 − 2g odd; 1/2 is 1-close to 0, 1 is not | holds | none |
| RegretMinimizationAndEquilibria §2.3 (addition) | 𝒮 = {{1,2}}, ε = 1/2; derivative of the entropy term | Φ₁ = 2; Φ₂ = 1.5 or 2.5; bound 2 + log 2 | two colours sum to 2Φ_(j−1); φ′ = log((1+ε)/(1−ε)) + ε/(1−ε²) ≥ 0; Lean statement matches | holds | none |
| Summary, line 13 (C03) | suppliers of 4.1 | five roadmaps | 4.1 Needs ComparisonSortingAndSelection §§4.1 and 4.2: six | count wrong | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ArithmeticTensorPrices §3.1 | main | yes | third bullet: real case with g ∈ ℤ and real error |
| 2.1 | ArithmeticTensorPrices §3.6 | this pull request | yes | (a)–(e) give (ii)–(vi) |
| 3.1 | BooleanCircuitsAndBitArithmetic §1.5 | open head | yes | derivations; first bullet is the bridge to circuits |
| 3.1 | BooleanCircuitsAndBitArithmetic §4.3 | open head | yes | offset code on ⌈log₂(2m+1)⌉ bits |
| 3.1 | BooleanCircuitsAndBitArithmetic §§7.2, 7.3 | open head | yes | encodings on w bits and tests; option code (1, e(y)), (0, 0^w) |
| 3.3 | BooleanCircuitsAndBitArithmetic §§1.1, 1.2, 1.4, 1.5 | open head | yes | circuits, subfunctions, juxtaposition, laws of derivations |
| 3.3 | BooleanCircuitsAndBitArithmetic §§5.1, 5.2, 5.3 | open head | yes | 5n − 3, 5n − 3, 4n − 3 for n ≥ 1 |
| 3.3 | BooleanCircuitsAndBitArithmetic §§6.1, 6.2 | open head | yes | ab + (b−1)(5a−3); 8n² + 5n − 1 with x/0 = 0 |
| 3.3 | BooleanCircuitsAndBitArithmetic §§7.2, 7.3 | open head | yes | numeral test ≤ w gates; option test |
| 4.1 | BooleanCircuitsAndBitArithmetic §8.3 | open head | yes | sorts every cyclic rotation of an up-then-down input |
| 4.1 | BooleanCircuitsAndBitArithmetic §8.4 | open head | yes | mirror form, standard comparators, sorts every linear order |
| 4.1 | ComparisonSortingAndSelection §§4.1, 4.2 | main | yes | comparators and networks; monotone maps commute; zero–one principle |
| 4.2 | BooleanCircuitsAndBitArithmetic §§1.2, 7.3, 8.4 | open head | yes | subfunctions; option code; h(h+1)·2^h/4 comparators |
| 4.2 | BooleanCircuitsAndBitArithmetic §§9.2, 9.3, 10.1 | open head | yes | S·(k + 2w_k + 4h + 2 + 4(L + w_d)); S·(8L + 4w_d − 3); Z₁ + Z₂ + 3w(M + Q) |
| 5.1 | ArithmeticTensorProductFormula §3.1 | open head | yes | views, joins, products, push-forward, pull-back, atoms |
| 5.2 | ArithmeticTensorProductFormula §§2.2, 2.3 | open head | yes | layouts; exact prices; wire value ‖a − b‖·ln q in its Checks |
| 6.4 | BooleanCircuitsAndBitArithmetic §5.3 | open head | yes | used by the Check only, as the section says |
| 8.1 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes | (F_d): a flat over ℚ on ℝ^d |
| 9.3, 9.4 | BooleanCircuitsAndBitArithmetic §10.4 | open head | yes | the form without the tag |
| 10.1, 10.4 | ArithmeticTensorPricesPartII §8.4 | open head | yes | d_p = p(E_ab(2)); (a) triangle bounds; (b) separation |
| 10.4 | ArithmeticTensorPrices §1.3 | main | yes | (a) sup-norm transference |
| 10.4 | BooleanCircuitsAndBitArithmetic §4.4 | open head | yes | (i) signed digits |

- Source locators checked against the text: the 15 sampled sections against 22 OAI26lib files at commit 25d68c0 (Scale, Near, Balance, CheckSpec, Paid, View/Defs, FeedbackSpec, SpeedSpec, TripSpec, Goal, Press/FeedbackAPI, Press/Result, Euc/Frame, Diag/Close, Barrier, Barrier/Sound, Speed/Assemble, Speed/Box, Proof, TaskSpec, StampSpec, Stamp, with Deploy/Ballot, Deploy/LoadTag, Deploy/Result, Sort/Reorder, Sort/Batch for 9.2, 9.3, 9.4 and 4.2); 12 ATG locators with printed pages read from the running heads (pp. 12, 17, 18–33, 35, 36, 37, 39, 47, 50): all correct. The README flags no locator as unverified.
- Library declarations opened at the pins: Mathlib `Tuple.sort`, `Tuple.eq_sort_iff` (Mathlib/Data/Fin/Tuple/Sort.lean), `Nat.le_pow_clog` (Mathlib/Data/Nat/Log.lean), `IsStable` (Mathlib/Order/Monotone/Defs.lean), `SignType` (Mathlib/Basic/Sign/Defs.lean); Tau Ceti `TauCeti.ComparatorNetwork.Sorts`, `sorts_of_sorts_bool`, `apply_comp_of_monotone` (TauCeti/Combinatorics/ComparatorNetwork/Basic.lean). A search of both pinned libraries finds no Boolean circuits, derivations, P-closeness or dual-test prices, so the docstring's "not statable" for 9.4 and 10.4 holds.
- Cross-roadmap citations resolved: every Needs citation (table above). The forward pointers ArithmeticTensorProductFormulaPartVI §§2.5, 3.1, 3.8, 7.1 exist at its open head, PartVII §11.1 and PartVIII §14.2 in their board designs, and Parts V and IX are board packages with filed texts. The market comparison with PartVI §3.1 in Scope was checked in both directions (directed connectedness implies the undirected one; doubling each wire gives the converse).
- Automatic checks and elaboration: every check passed at this head. My own runs: dependency check "depcheck: 84 roadmaps, 341 edges, 0 problem(s)"; section check "sections: 0 finding(s)". `lake env lean` on `Suggested.lean`: two warnings, both `sorry` (lines 72 and 119). `#check @name` for all 9 declarations on a copy: each type matches its README statement, no binder lost. One-tactic probe: `simp` makes no progress on the cut, `simp_all` with the definitions unfolded and `simp` with the runs unfolded leave both theorems open; every definition has a real body.
- Downstream use: deployment class (9.4), 7 clauses: scale → 1.1; Large_k → 1.2; taggable worker → 6.1(b), 3.2, 3.1, BooleanCircuitsAndBitArithmetic §1.5; task → 9.1; gate counts on records → 3.1, BooleanCircuitsAndBitArithmetic §§7.2–7.3; plan → 6.2; exact equality → 9.1(c), 6.2(c).
- Downstream use: stamp class (10.3(f), 10.4), 7 clauses: market → 10.1(a); request and ask → 10.1(b); quote → 10.1(c), ArithmeticTensorPricesPartII §8.4; keys, loads, tickets → 10.2; balance → 2.2; gate counts → 3.1, BooleanCircuitsAndBitArithmetic §4.3; order of the quantifiers N, then D, L, H, then B → 10.3(f).
- Downstream use: the four classes and their meeting (8.1, assembled by ArithmeticTensorProductFormulaPartIX), 6 clauses: (F_d) → ArithmeticTensorProductFormulaPartIII §2.1; Large_k → 1.2(i)–(ii); Feedback → 6.4; Speed → 7.3; Trip → 7.4; the step (F_k) ⇒ (F_(k+1)) for k ≥ 2 → 8.1. None is statable at the pins (no circuits, no tensor prices), as the docstring says.
- Filed text: 10 sections compared (§§1–10 of board issue 40862, with its preamble and end goal); departures: none. The clause on cyclic rotations is carried as the citation of BooleanCircuitsAndBitArithmetic §8.3, where that text now stands; the two additions are carried as ArithmeticTensorPrices §3.6 and RegretMinimizationAndEquilibria §2.3; the routes named for §8 follow the later parts' present numbering.

Overlap check: read BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormulaPartVI, NoPatchRuleByDiagonalizationPartV, NoPatchRuleByDiagonalizationPartIV, ArithmeticTensorProductFormulaPartIII, ComparisonSortingAndSelection, ArithmeticTensorPrices. The mirror form and its sorting: owner BooleanCircuitsAndBitArithmetic §8.4, cited by 4.1, which states only the layered form on records. P-closeness: owner ArithmeticTensorPrices §§3.1 and 3.6, cited by 2.1. Markets of ArithmeticTensorProductFormulaPartVI §3.1 and of 10.1: two objects, compared in Scope. RegretMinimizationAndEquilibria §2.3: two adders of one id (C01). The two NoPatchRuleByDiagonalization parts share no object. Balance certificates, permutation calls, taggable workers, paid functions: found only here.

Source independence: 21 passages compared with 2 sources (14 definitions and docstrings of OAI26lib, 7 passages of ATG); the longest shared run is 5 words ("tails of an exact sum", a mathematical phrase); largest share OAI26lib, 28 of 40 locators; contents compared with ATG's table of contents (Sections 5–13) and with the library's file layout: independent. The order of the layers is forced by the Needs lines (6 needs 1–3; 7 needs 5 and 6; 8 needs 6 and 7; 9 needs 3, 4 and 6; 10 needs 2 and 3), Layers 2, 3, 7 and 9 each join several files, and no run of layers maps onto ATG's sections.

Research link: Layers 6–10 state the objects, the four classes and two inputs of the induction on the dimension of a flat in OpenAI, Arithmetic tensor geometry (2026), Sections 9–11 (Theorem 9.1, Lemma 10.1), and in its Lean library HeckeWeil/Flats. Layer 4's network is Batcher's bitonic sorter (1968). This rests on the README and on the ATG and library files read.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics, and importance and fit: all four headlines and the central notions are in openai/math, HeckeWeil/Flats (Balance.cut, Sort/Pass sorted, Deploy/Result deploy, the Stamp API instance), built on tensor geometry. Field: mathematics. Sources by OpenAI; the pull request's author matches none.

## Not verifiable

- Whether the OAI26lib terms the README calls proved (Barrier/Sound bound, Deploy/Result deployAPI, the Stamp API instance) are free of `sorry` and of extra axioms: the library was read as text and not built. The README rests nothing on it (Conventions).
- The library steps behind the T2 routes of 9.4 and 10.4 (Deploy/Worker, Blocks, Script, Divide, Pack, Layout; Stamp/Minimum, Buy, Grid, Template, Lattice, Series): the top-level statements and instances were read, the files beneath them were not, as the README's status says of itself.
- The circuit-size counts of 3.3 (numbers of logic gates) that the README takes from the statements of the library's rules, and the count of 9.3: the statements were read; their proofs are closed there by the library's own tactics.

## Source issues

- none

## For the human reviewers

- Licence: `Close`, `HasBalance`, `partner` and the layered network of `Suggested.lean` follow OAI26lib's `Near`, `Balance`, `Bitonic.Pass.peer` and `network` closely, under other names; these are in openai/math (Apache-2.0), HeckeWeil/Flats/Near.lean, Balance.lean and Sort/Pass.lean.
