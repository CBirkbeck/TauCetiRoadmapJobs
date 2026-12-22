<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43189#issuecomment-7969505129 -->
Red team round 2 pass a (claude) of 147dd21

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (ATG Definition 5.1, Lemma 5.10, Sections 9.1, 9.2 and 11 and the paragraph on sorting; OAI26lib docstrings of Balance, Tagged, the stamp class, Tasks, Dictionary, Fast, Prepared and joint), none shared beyond runs of five words that the mathematics forces; largest share OAI26lib, 28 of 40 locators; contents compared with ATG (its Sections 5, 9, 10, 11 against Layers 2 and 10, 1 and 7 and 9, 6, 3: not in its order) and with OAI26lib (a folder of files with no order of its own): independent.

**Research link:** the README's Summary and ATG Sections 9–11 (OpenAI, 2026): the scales, two-error calculus, permutation calls, deployment and stamps are the objects of that manuscript's induction on the dimension of a flat, which the collection's formal assemblies on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups take as input.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib and ATG, an unrefereed code repository and preprint of github.com/openai/math, which carry all four headlines (Balance.cut, Sort/Pass sorted, deployAPI, the stamp class). Field: mathematics. Personal: authors "OpenAI", no match with the pull request's author. Fit: lowest rung is Mathlib filters and `TauCeti.ComparatorNetwork`.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second round. Round 1 raised no finding, only small corrections and format notes; each is repaired at this head (table below), one format note was declined with a reason that I checked and that holds, and no repair introduced an error. I then ran the whole pass again, this time against the library's files themselves (35 opened, every definition of Layers 1–10 compared clause by clause), against every cited supplier section at its present text, and against the two units added to suppliers. Every statement I could recompute holds, the two Lean headlines say what README 2.2(i) and 4.1(i) say, and both additions are true and placed by the rule. No finding; one small correction and two format notes, none blocking.

Findings: none.

## Round 1 remarks, verified at this head

Round 1 had no finding (P1 or P2). Its small corrections and notes, by pass and number:

| remark of round 1 | state | witness at this head |
| --- | --- | --- |
| pass a C01: the README named part (a) of the unit added to RegretMinimizationAndEquilibria where ArithmeticTensorProductFormulaPartVI applies (a′) | repaired | Conventions, line 31: "its part (a′), few rows of small mean, is applied by ArithmeticTensorProductFormulaPartVI"; Scope, line 821: "applies RegretMinimizationAndEquilibria §2.3(a′) at ε = 1"; the contract, line 886, lists (a), (a′) and (b) apart, and each agrees with the unit (threshold N ≥ max(1, R·ln\|J\|/(ε²·v)), mean (1 + 2ε)·v) |
| pass a C02 = pass b C01: the needs of 9.2 named a supplier its route does not use | repaired | line 627: "*Needs:* Mathlib `Real.log`."; line 689: "9.2 needs only the libraries"; the comparison paragraph (line 625) stays. I reran the route: it uses the rule, the two inequalities for ln(1 ± 1/h) and the count of the total weight only |
| pass a C03 = pass b N02: needs missing a section | repaired | 9.4, line 672, now lists §1.2; 6.4, line 459, lists BooleanCircuitsAndBitArithmetic §5.3; 7.4, line 541, lists §1.1; the Dependencies lines 475, 557 and 689 follow. No cycle: 1.2 needs only 1.1 |
| pass a C04 and pass b C05: three boundary hypotheses | repaired | line 81: "for M > max(B, g, k)"; line 358: "When p ≠ q and \|Y\| ≥ 2 it is seen at no single point … for \|Y\| = 1 it is the constant 1, paid at 0"; line 138: "for nonempty I, a certificate … gives a table" |
| pass a C05 = pass b C03: ArithmeticTensorProductFormulaPartVI's design plans the same new section | no edit was asked of this package | still so; see N02 below |
| pass b C02: Parts V, VIII and IX cited by the numbers of their filed texts | repaired | Conventions, line 23: "5.2 and 8.1 cite ArithmeticTensorProductFormulaPartV, ArithmeticTensorProductFormulaPartVIII and ArithmeticTensorProductFormulaPartIX in the numbering of the target statements that specify those parts, §n(x) being clause (x) of their section n" |
| pass b C06: route (11) of 3.3 at an option of a payload of width 0 | repaired, and correct | line 243: "for an option of a payload of width 0, whose two bits are constants, the validity bit 1 (or ¬f when the payload type is empty) and the all-zero bit ¬f, one gate for its one pin". Recomputed: payload {∗}: codes (0), (1), valid ≡ 1, zero = ¬f, 1 gate ≤ 4·1 − 2; payload ∅: valid = zero = ¬f, 1 gate; payload of width a ≥ 1: (4a − 2) + 3 ≤ 4(a + 1) − 2; product of widths (1, 1): 2 + 2 + 2 = 6 = 4·2 − 2 |
| pass b C07: the sorting half of the Lean headline is the supplier's theorem read through a key | repaired | docstring of `runLayers_mirrorLayers_sorts`: "The monotonicity is the sorting theorem of the mirror form, BooleanCircuitsAndBitArithmetic 8.4, read through `κ`; the layers acting on records and the permutation of the records are this roadmap's." |
| pass a N01: the needs line of 2.1 cites a layer where two sections are used | not applied, with a reason that holds | §3.6 of ArithmeticTensorPrices exists only as this package's unit until the port, and a needs line naming it is refused as unresolved; the exact ids stand in the Dependencies of Layer 2 (line 160), the route of 2.1 and the contract. The line should name §§3.1 and 3.6 once the unit is in the supplier |
| pass a N02 = pass b N03: two shorthands | repaired | line 791: "which ArithmeticTensorProductFormulaPartVII §11.1 proves"; line 821: "(ArithmeticTensorProductFormulaPartVI §2.5)" |
| pass a N03 = pass b C04: "Short decks" in the added unit | repaired | unit, part (a′): "*Few rows of small mean*"; the docstring of `exists_rows_mean_le` likewise |
| pass b N01: "the tree" | repaired | line 347: "ArithmeticTensorPricesPartII §8.4(a) bounds prices from above by restrictions and moved legs, not by this calculus" |

No repair changed a statement, an id or a Lean signature; the nine elaborated types are those of round 1.

## C01 — The last sentence of the Check of 7.4 gives the saving of a trip against the direct payment as E/r^500, which is its saving against the full price 2k·E

A reader takes from "So a witness of Trip saves E/r^500 against the direct payment of the rail" (line 549) that the direct payment is 2k·E. It is 2k·n, as the sentence before says, and n may be as small as E − E/r^900. The cost of a witness is 2k·E − E/r^500, so against the direct payment it saves E/r^500 − 2k·(E − n), which lies between E/r^500 − 2k·E/r^900 and E/r^500 and equals E/r^500 only when n = E. The Check's conclusion stands (the saving is positive, as 2k < r^400). The sentence would read: "So a witness of Trip saves more than E/r^500 − 2k·E/r^900 > 0 against the direct payment of the rail, and E/r^500 against the full price 2k·E of 7.3."

## N01 — Four sections use values of the scale and reach §1.1 only through §6.1; the Dependencies line of 7.4 calls §1.1 a need of its Check alone

6.2 (e_cmd, C_pl), 6.4 (the precision 10·r·E), 7.3 (r⁵·E, E·s^400, E/r^100) and 9.1 (m_in, n_key, n_st, C_t, quota) are stated with numbers of 1.1 that their needs lines do not list; and Trip(c) itself, not only its Check, is stated with E, r and s, so line 557 ("its Check needs 1.1") undersells what line 541 lists. Adding §1.1 to those four needs lines, and dropping "its Check" for 1.1 in line 557, would make each line say what its section reads.

## N02 — ArithmeticTensorProductFormulaPartVI's design still plans the same new section of RegretMinimizationAndEquilibria, and cites its statement as part (a)

That design (its 2.5, the Dependencies of its Layer 2 and its supplier list) adds "RegretMinimizationAndEquilibria §2.3" and applies "part (a) at ε = 1"; in the unit this package writes, that statement is (a′). The second to merge renumbers its addition and its citations; if it cites this unit instead, it cites (a′).

## Verified sound

**The pass, statement by statement** (recomputed in this round; "lib" means compared with the declaration in the library file named in the section's locators).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 scale, free values | the five derived inequalities at g = 10^18; lib Scale | 2^dS ≥ dS² for dS ≥ 4; S ≥ dS ≥ g³·M gives S² ≥ g·M·S; S⁴ ≥ g·S²; 2^23 = 8388608 ≥ 23⁵ = 6436343; fields k_lower … q_eq of the library agree one by one | ok | none |
| 1.1 powers of two, Check | exponents | P: h + 10000·dp − 4S; q: 10·S² − 20·M·S ≥ 0; P/q/T: h + 10020·dp − 4S − 10·S² − S⁴ > 0 as h ≥ g·S⁴ | ok | none |
| 1.2 Large, (i), (ii), Checks | k = 0; Q = [R0 ≥ M²]; lib Large | four nested eventualities in the order M, R0, R, dS; k = 0: no scale, Large_0(false); R0 = g·M ≥ B and g·M < M² for M > max(B, g, k) | ok | none |
| 2.1 (i)–(vii) | I = ∅; i < 0 and i ≥ 0 in (iii), (vi) | (iii) multiple 2^(z+i)·d with z + i ≥ z′, error 2^(i−z) ≤ 2^(−z′); (v) 2^(−m) + 2^(−n) ≤ 2^(−r); (vi) i ≥ n: a multiple of 2^n; i ≤ −(n + m): at most 2^(−n) | ok | none |
| 2.1 Checks | 3 × 1/4 at z = 2; 0, 1/2, 1 at z = 1 | \|3/4 − 4d\| ≥ 13/4 for d ≠ 0; \|−1 − 2d\| ≥ 1 > 1/2 | ok | none |
| 2.2 (i), README and Lean | tests [l > b] at c = −(z + m), [l ≤ b < u] at c = z + L·m | tail ≤ 2^(−z); middle in 2^z·ℤ; total = kept + middle + tail | ok | none |
| 2.2 (ii)–(vii) | J = ∅; one term; both directions of (vii) | (v) low \|J\|·2^(c+m) ≤ 2^(c+n), high 2^(c−L·m)·ℤ ⊆ 2^(c−L·n)·ℤ; (vii) tests ±2^(L·l) and 2^(−H·u) at one pair | ok | none |
| 2.2 Checks | f = 1, lo = 5; f = (1, −1), lo = (0, 1); f = 1/2 | m ≥ 5, cut at b = 4 forces z = 0; Σ 2^l·\|F_l\| = 3, least mass 2, mass 0 would give 0 ≈_1 1; L·m ≥ 1 | ok | none |
| 2.2 Remark, against ArithmeticTensorPrices §6.1 | exponents | \|F_l\| ≤ 2^(−(L·l − m)); F_(l,u) ∈ 2^(H·u − L·m)·ℤ; converse Σ_l 2^(L·l)·\|F_l\| ≤ \|R\|·2^m | ok for nonempty I | none |
| 3.1, 3.2 | sign code; n = w = 1; t = 0; lib signEquiv, Bus (Option), Checks, Call, Tagged | zero ↦ none, neg ↦ some true, pos ↦ some false, so (0,0), (1,1), (1,0); 2 valid of 4 triples = 1!·2^1; ℤ(2) on ⌈log₂ 5⌉ = 3 bits | ok, same as lib | none |
| 3.3 rules against lib | constants | 64·(1 + \|α\|)·(width β + width α); 65536·\|ι\|; 16·n; span·2048·(1 + span x + span y); span·65536·(…); 65536·(1 + ⌈log₂ m⌉); 1024·width; span x = clog₂(peak + 1) | same | none |
| 3.3 routes | counts | (5) \|α\|·w_α + (\|α\| − 1)·w_β; (6) 2\|t\| − 1; (7) 5n − 3 + n; (8) ab + (b − 1)(5a − 3) ≤ 6ab; (10) 2·(6w − 3), ⌈log₂(2m + 1)⌉ ≤ ⌈log₂ m⌉ + 2; (11) as in the table above | ok | none |
| 4.1 network, README, Lean and lib | h = 0, 1, 2; lib pivot, lift, merge, network | pivot h true has mask 2^(h+1) − 1 and bit h, pivot h false mask 2^h; `mirrorLayers 2` = [(0,1), (1,3), (0,1)]; 1,0,1,0 → 0,1,0,1 → 0,0,1,1; lengths 0, 1, 3, 6, 10 ≤ h² | ok, same as lib | none |
| 4.1 exchange rule in Lean | ties, upper and lower position | lower i keeps x i iff κ(x i) ≤ κ(x partner); upper i keeps x i iff κ(x partner) ≤ κ(x i); a tie exchanges nothing; exactly one of a pair has bit b = 0 | a permutation, (min, max) on κ | none |
| 4.2 (ii)–(iv) against BooleanCircuitsAndBitArithmetic §§9.2, 9.3, 10.1 | counts | (k + 1) + 2w_α + 4h + 2 + 4(1 + w_α + h + w_β) = k + 7 + 6w_α + 8h + 4w_β; S ≤ n(1 + h)²/2; second sort 8(2h + 1) − 3 = 16h + 5; Z₁ + Z₂ = S·(8w_ι + 24h + 8w_α + 14) | ok, below C_sort and the lib's bounds | none |
| 5.1 rules against lib Paid; order of views | eight constructors | pull asks V.comap s ≤ W, and V ≤ W means "related under W implies related under V"; wires: dist·clog; mix: 8·k·r·clog; place: r•x + p, cost r·a | same | none |
| 5.1, 5.2 Checks | negative cost; wire on 3 and 4 letters | every rule keeps "a < 0 ⇒ f = 0"; 2·ln 2 = 1.386 > ln 3 = 1.099; 2·ln 2 = ln 4 | ok | none |
| 6.1–6.4 against lib FeedbackSpec | all constants; fetch, Cmd.eval, Plan.eval, incoming, input, coeff, eval, Feedback | pageCount … graphSize as in the README; incoming bit β(v′, l + shift_δ(v′), δ), v′ = step_δ⁻¹(v); precision 10·r·E | same | none |
| 6.4 Check | flags [j ≥ 10·r·E] | rows are nonempty (the pin is an injection of a nonempty set); the comparison takes at most 4n − 3 gates on n ≤ 2h bits, below h² | ok | none |
| 7.1–7.4 against lib SpeedSpec, TripSpec | Fast, Speed, Trip, the two views | a, b ≤ T^100000; r⁵·E, 2^(E·s^400), 2kE − E/r^100; n ≤ E ≤ n + E/r^900, r·E, 2^(E·s^500), E/r^500; pole of (true, i) is +e_i | same | none |
| 7.2 bullet, 7.3 Check | k = 0, 1; w ≡ 1 | k wires at distance 2 on 2^n letters: 2k·n; f(y) = 1, d = 0 | ok | none |
| 7.4 Check | n = E and n = E − E/r^900 | saving against the direct payment E/r^500 − 2k·(E − n) | conclusion ok; last sentence loose | C01 |
| 8.1 against lib Goal, Press/FeedbackAPI, Diag/Close, Barrier, Speed/Assemble, Speed/Box | bounds on k, hypotheses, what each term takes | (F) 1 ≤ k, ¬Flat(k + 1), from three classes; (S) 2 ≤ k, ¬Flat(k + 1), from the box class and two routing classes; (D) 2 ≤ k, its term valid at every scale; (B) 2 ≤ k, Flat k | same | none |
| 9.1 against lib TaskSpec | steps, uses, quota clause | 8·arity·q steps at arity σ + 1; uses count i ≤ σ; clause only when the roster's value is nonzero | same | none |
| 9.2 statement and route; lib Ballot | h = 2, three jobs; the cap | at one visited cell the two choices give (w + ⌊w/h⌋ + 1) + (w − ⌊w/h⌋ + 1) = 2w + 2, so the two totals rise by 4\|Σ\| together and the chosen one by ≤ 2\|Σ\|; totals 4/4, 6/6, then 9 against 7, x = (0, 0, 1); h²·ln(1 + 1/h) ≥ h − 1/2, h²·ln(1 − 1/h) ≥ −(h + 1) | ok, same rule as lib (accrue, step, vote, discrepancy) | none |
| 9.3 against lib LoadTag | ι = {0, 1}, d = (5, 7), a = (1) | padding repeats one table record; v = (5) fails, v = (7) passes with the identity; bound 2^50·(1 + n)·(1 + w) | same | none |
| 9.4 step 4; lib Deploy/Result | sizes | 2·m_in·(T·n_pg + 1 + C_t) ≤ 2^(2h)·2^(2h+1) < 2^(10h); deploy holds at every scale with no class | ok | none |
| 10.1–10.3 against lib StampSpec | Market, Quote, Key, Sound, Offers, the class | connectedness by properties invariant along paid wires; seven clauses; ∃ N > 0 ∀ D, L, H > 0 ∃ B > 0 | same | none |
| 10.3 Check | D = ∅, μ = 0 | ticket 1 = ask; mass 0 certificate of the one term 1; code ≤ (\|A\| + 3)(1 + w + b) bits | ok | none |
| unit, ArithmeticTensorPrices §3.6 | Gaussian g; the three Checks | (c) error 2^(k−P); (d) Re(−1 − 2g) odd; (e) 1/2 is 1-close to 0, 1 is not | ok | none |
| unit, RegretMinimizationAndEquilibria §2.3 | (a) J = 2, R = 1, ε = 1/2, N = 5; (b) 𝒮 = {{1, 2}}, ε = 1/2 | Σ q = 3.552, 5 − 3.552 = 1.448 > 1.386, 1.5·3.552 + 1.386 = 6.714 ≥ 5; (a′) (R/ε)·ln\|J\| ≤ ε·v·N; (b) Φ₂ = 1.5 or 2.5, derivative ln((1 + ε)/(1 − ε)) + ε/(1 − ε²) | ok | none |

**Suggested.lean** (9 declarations read; elaborated types as supplied to this pass, no Lean run here).

| declaration | context | README | value on each side | result |
| --- | --- | --- | --- | --- |
| `Close` | none | 2.1(a) | \|x − y − 2^z·d\| ≤ (2^z)⁻¹ on both | same |
| `HasBalance` | `{I} [Fintype I]` in the signature | 2.2(b) | low: 2^(c + L·l) to 2^(c + m); high: 2^(c − H·u)·ℤ to 2^(c − L·m)·ℤ | same |
| `HasBalance.cut` | binders explicit | 2.2(i) | z + m ≤ L·(b + 1), z + L·m ≤ H·(b + 1); filter lo ≤ b ∧ hi ≤ b | same, true |
| `partner` | none | 4.1(a) | i ⊕ m below 2^h for m < 2^h; identity otherwise, never reached by the network | same |
| `layerStep` | `[DecidableRel r]` explicit | 4.1(a) | as in the table above | same |
| `mergeLayers`, `mirrorLayers`, `runLayers` | none | 4.1(a) | lists for h ≤ 2 as above; fold from the first layer | same |
| `runLayers_mirrorLayers_sorts` | `[LinearOrder β]` explicit | 4.1(i) for the relation through κ | a permutation of positions and monotone keys | same, true |

Headlines of the README: the cut and the mirror network are stated; exact deployment and the stamp class are named in the module docstring with what is missing (gate counts on encoded types; dual-test prices). I searched the pinned Mathlib and Tau Ceti for circuits and derivations: only matroid and graph circuits, and `TauCeti.ComparatorNetwork` with no bitonic network. Nothing is padding. No `set_option`, no sorry'd data, `theorem` throughout, the four imports exist at the pin. Library names in the contracts opened at the pin: `Nat.le_pow_clog`, `Tuple.eq_sort_iff` (with `IsStable`, in Mathlib/Order/Monotone/Defs.lean), `Real.abs_exp_sub_one_sub_id_le`, `Real.add_one_le_exp`, `SignType`, and Lean core `Nat.xor_lt_two_pow`.

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ArithmeticTensorPrices Layer 3 (§§3.1, 3.6) | §3.1 on main; §3.6 is this package's unit, the next free id after 3.5 | yes: P-closeness, the real case in its third bullet | see the table of round 1, pass a N01 |
| 3.1 | BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2, 7.3 | yes | yes: derivations on any set of situations with constants free and the bridge to circuits; offset code on ⌈log₂(2m + 1)⌉ bits; encodings; option code | |
| 3.3 | BooleanCircuitsAndBitArithmetic §§1.1, 1.2, 1.4, 1.5, 5.1, 5.2, 5.3, 6.1, 6.2, 7.2, 7.3 | yes | yes: 5n − 3, 5n − 3, 4n − 3; ab + (b − 1)(5a − 3); 8n² + 5n − 1 with the convention at 0; numeral test ≤ w gates; option test | |
| 4.1 | BooleanCircuitsAndBitArithmetic §§8.3, 8.4 | yes | yes: the merge sorts every rotation of a nondecreasing-then-nonincreasing input; the mirror form sorts every linear order | |
| 4.1 | ComparisonSortingAndSelection §§4.1, 4.2 | yes (main) | yes: comparators, the permutation of outputs, monotone maps, zero–one principle | |
| 4.2 | BooleanCircuitsAndBitArithmetic §§1.2, 7.3, 8.4, 9.2, 9.3, 10.1 | yes | yes: the counts recomputed above | |
| 5.1 | ArithmeticTensorProductFormula §3.1 | yes | yes: views of finite support, join, products, push-forward, pull-back, atoms | |
| 5.2 | ArithmeticTensorProductFormula §§2.2, 2.3 | yes | yes: layouts; exact prices, −∞ exactly at 0; the wire value ‖a − b‖·ln q in the Checks of 2.3 | |
| 6.4 | BooleanCircuitsAndBitArithmetic §5.3 | yes | yes: comparison with at most 4n − 3 gates | Check only |
| 8.1 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes: flats, (F_E), (F_d) | |
| 9.3, 9.4 | BooleanCircuitsAndBitArithmetic §10.4 | yes | yes: its bullet "Without the tag" | |
| 10.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes: dual-test prices, p(0) = 0, d_p(a, b) = p(E_ab(2)) | |
| 10.4 | ArithmeticTensorPricesPartII §8.4 | yes | yes: (a) d_p(g_i, g_j) ≤ w_p(g) ≤ Σ_i d_p(a, g_i); (b) for finite nonempty S; its route to (b) passes through its 5.2, whose needs do not include its 8.1 | |
| 10.4 | ArithmeticTensorPrices §1.3 | yes (main) | yes: (a) sup norms | |
| 10.4 | BooleanCircuitsAndBitArithmetic §4.4 | yes | yes: (i) | |
| unit §3.6 | ArithmeticTensorPrices §3.1 (its own roadmap) | yes | yes | |
| unit §2.3 | RegretMinimizationAndEquilibria §1.2 (its own roadmap) | yes | yes: `hedge`, the payoff convention, the bound log n/η + η·Δ²·T/8 | |

The sections of other parts named in status lines and in Scope exist in the designs on the board: ArithmeticTensorProductFormulaPartVI §§2.5, 3.1, 3.8, 7.1 and ArithmeticTensorProductFormulaPartVII §11.1. The ids of ArithmeticTensorProductFormulaPartIV that the design of Part VII cites in the passages I read (1.1, 2.1(i), 2.2, 3.1, 3.3, 6.1, 6.3 and 9.1) all exist here.

**The additions.** Both units stand at the end of their layers with the next free id (3.6 after 3.5; 2.3 after 2.2), neither supplier mentions the id, each has the form of the last unit there and the supplier's own needs label, no record line, no gap, no hidden text. The ArithmeticTensorPrices unit cites the library only at a locator this README gives in 2.1. The four declarations for RegretMinimizationAndEquilibria use `hedge`, `OnlineAlgorithm.play` and `simplex` as that roadmap's file declares them; the sum in `hedge_sum_le_mul_add` binds the dot product and not the added constant. CombinatorialDiscrepancy does list "algorithms that find colourings" as not treated.

**Policy.** The change is the package folder alone. No pull-request number, process narrative, machine path, `lemma`, `set_option`, gap or hidden character in the README, the Lean file or the units; all 28 sections have a locator and a needs line.

**Direction of supply.**

    depcheck: 83 roadmaps, 330 edges, 0 problem(s)

**Needs of the sections.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
    sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Ownership.** Searched by object on main and at the open heads: balance certificates, permutation calls, paid functions and the Lean names of this file occur in no other roadmap. The mirror form is BooleanCircuitsAndBitArithmetic §8.4's and is cited; the one shared object is the section of N02.

**Counts.** Declarations read: 9, and 4 in the addition. Targets read: 28 sections and 2 units. Locators verified: ATG 12 of 12 (printed pages read from the running heads, which agree with the page markers); OAI26lib 35 files opened, and the declaration names of the Locators lines of 1.1–4.2, 5.1, 5.2, 6.1–7.4, 9.1, 9.3, 9.4, 10.1–10.4 found in them. Checks tested: 57 in the README and 6 in the units, those with numbers recomputed. Sibling citations checked: 17 rows above and 5 sections of Parts VI and VII.

Source independence: 14 passages compared with 2 sources (ATG Definition 5.1, Lemma 5.10, Sections 9.1, 9.2 and 11 and the paragraph on sorting; OAI26lib docstrings of Balance, Tagged, the stamp class, Tasks, Dictionary, Fast, Prepared and joint), none shared beyond runs of five words that the mathematics forces; largest share OAI26lib, 28 of 40 locators; contents compared with ATG (its Sections 5, 9, 10, 11 against Layers 2 and 10, 1 and 7 and 9, 6, 3: not in its order) and with OAI26lib (a folder of files with no order of its own): independent.

Research link: the README's Summary and ATG Sections 9–11 (OpenAI, 2026): the scales, two-error calculus, permutation calls, deployment and stamps are the objects of that manuscript's induction on the dimension of a flat, which the collection's formal assemblies on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups take as input.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib and ATG, an unrefereed code repository and preprint of github.com/openai/math, which carry all four headlines (Balance.cut, Sort/Pass sorted, deployAPI, the stamp class). Field: mathematics. Personal: authors "OpenAI", no match with the pull request's author. Fit: lowest rung is Mathlib filters and `TauCeti.ComparatorNetwork`.

Filed text: 10 sections compared, with the preamble, the three filed additions and the end goal; departures: none. The clause on cyclic rotations filed as an addition to ComparisonSortingAndSelection is carried as the citation of BooleanCircuitsAndBitArithmetic §8.3, where that text now stands; the routes of the filed text, §8, board issue 40862, for (F) follow Parts VI and VII to their present ids; the addition filed in the needs of §9, board issue 40862, is made as filed and cited in Conventions, 9.2, Scope and the contracts, while the needs line of 9.2 names only what its route uses.

## Not verifiable

- ArithmeticTensorProductFormulaPartV §§8(b) and 10, ArithmeticTensorProductFormulaPartVIII §14(c) and ArithmeticTensorProductFormulaPartIX §§1 and 2(a): those parts have a filed text on the board and no roadmap text, so the ids are the filed ones, as the Conventions now say.
- The proofs beneath the T2 routes of 9.4 and 10.4, rule (9) of 3.3 beyond span(y) ≤ span(x), and the library's own gate constants: I read the statements and the terms that assemble them (deploy, the instance of the stamp class, Engine.sound), not the files beneath.
- Elaboration: no Lean was run in this pass.
- The semantic search of library near-matches was unavailable; the name and constant searches found no declaration of either theorem at the pins.

## Source issues

- none

## For the human reviewers

- **Licence.** `Close`, `HasBalance`, `partner`, `layerStep`, `mergeLayers`, `mirrorLayers` of `Suggested.lean` restate Near, Balance, Pass.peer, Pass.step, merge and network of OAI26lib (Near.lean, Balance.lean, Sort/Pass.lean; Apache-2.0); the body of `partner` coincides with Pass.peer.
- **Licence.** Both sources are unrefereed and machine-written by the repository's own account; the README says so in Conventions and References.
- **Arrangement.** Each layer restates one group of the library's specification files (1 Scale; 2 Near, Balance; 3 Wire, Sign, CheckSpec; 4 Sort; 5 Paid; 6 FeedbackSpec; 7 SpeedSpec, TripSpec; 8 Goal; 9 TaskSpec, Deploy; 10 StampSpec, Stamp), as the filed text asks.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "147dd21b875abfeb3c4e54ca1be75c1a79d384e0", "job": "RT-ArithmeticTensorProductFormulaPartIV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
