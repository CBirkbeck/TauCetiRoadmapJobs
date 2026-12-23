# Review of ArithmeticTensorProductFormulaPartVII (pull request #8104 at bb06fbe)
**Verdict:** accepted

**Summary.** Accepted, with no finding: the fifteen sampled sections agree with the OpenAI library at commit 25d68c0 and the Layer 12 locators with the two manuscripts, and each of the 136 supplier citations on the *Needs* lines resolves, at the supplier's present head, to a section that states what is used. The four statements of the supplier addition DecisionTreeComplexity §1.5 are true; each follows by induction, checked in Lean. There is one small correction (the description does not say that `Suggested.lean` declares nothing, or that the addition appends declarations to DecisionTreeComplexity's file) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The description does not say that `Suggested.lean` declares nothing, nor that the supplier addition changes DecisionTreeComplexity's `Suggested.lean`.

A reader of "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" expects statements in the file, and "nothing else in those folders changes" reads as if the supplier's Lean file were untouched. At this head `TauCetiRoadmap/ArithmeticTensorProductFormulaPartVII/Suggested.lean` has no declaration (its docstring names each headline with the carriers it lacks), so the validation line's "`sorry` as the only warning" has nothing to refer to. And `TauCetiRoadmap/DecisionTreeComplexity/Suggested.lean` gains the inductive type `ValuedDecisionTree` with five definitions and four theorems. The two sentences could read, for instance: "`Suggested.lean` declares nothing: no headline is statable at the pins, and its docstring names each with what it lacks. Supplier addition: DecisionTreeComplexity §1.5 (decision trees with values in any set), at the end of its Layer 1, with its declarations appended to that roadmap's `Suggested.lean`."

## N01 — Several letters, and the word "slot", each name two objects, but the Conventions record the double use only of H and of lo/hi.

The letter k is the scale's dimension in 1.4 and 10.4 (#pages = 2·k·(P/q/T)) but the pack size in Layers 4–8. The letter s is a stage or a stock (1.3, 8.1) and also the scale's s (s^400 in 3.1). The letter p is the scale's p and also a price in the route of 4.2. The letter r is the scale's r, a report (2.4) and the exponent of (M) (11.2). A "slot" is a slot of keys (1.2) and also a slot of 𝔽₂^k in a layout (4.1). A line in the Conventions, as for H, would help the reader.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(i) uniform tape | I = ∅; X = {0,1}² with one bit used twice | fee 0: all 2^vol scratches read the one element; shared bit: 01 read by 0 scratches, not 2^(vol−2) | holds; distinct bits needed | none |
| 1.2 reservation | [l, l); l > h; A = ∅ | [l, l): 𝒫 on every dictionary; l > h: nothing reserved; Nat.clog 2 0 = 0 gives the empty family in [n, n + 1) | holds | none |
| 1.3(i) Advance ⇒ Run | n = 0; n ≥ 1 | qual(n) = 32rE − n ≤ 64rE = aim; Run(s, t; 0) false by definition | holds, n > 0 needed | none |
| 1.3 identity-draft Check | λ = 0 | clause 6: 0·charge − 1 = 0 gates, a projection with constants; audit = empty product 1 = [true]; clause 11 reflexive | holds | none |
| 1.4 composition (headline) | n, l ≥ 1; l = 0 | (n·ch − 1) + (l·ch − 1) + 1 = (n + l)·ch − 1; aim − 2E ≥ 32rE ≥ qual(n); qual(n + l) < qual(n) iff l ≥ 1 | holds; l = 0 breaks both counts (its Check) | none |
| 1.4 bounds computed by hand | n ≤ p, k ≤ M ≤ p | width ≤ n·(E/H)·2^(10⁹·dp) ≤ E as (10⁹ + 1)·M·S ≤ 10·S²; fee ≤ 2kn·E/p^13 ≤ E | holds | none |
| 2.1 reading (sample) | parity of two bits | read in 2; a tree of time ≤ 1 is a leaf or one node with two leaves; Pr/Tree.lean Read.bind, pair, pi give n + m and Σ m_i | matches library | none |
| 2.2 processors | n = 0, 1, 2; arity m = 0 | 0 < 1, 1 < 2, 3 < 4 subtrees; m = 0 forces time 0, a leaf at the start state | holds; Pr/Scan.lean processor, card_hull | none |
| 2.3 scans | A = C = 𝔽₂, bits 1, 0, 1 | (1 + 2·#I)·2 ≤ 2^(p^4096); output (−1)^0 = 1 | holds; hypotheses as Pr/Scan.lean scan | none |
| 2.4 validators | sizes at a scale | log₂ of the state bound ≤ p + p^256 + 1 + (p^32 + 1)(8p + 1) ≤ p^4096; log₂ #(A × reports) ≤ p^400 + p^34 + 1 | holds; hypotheses as Validator.build | none |
| 3.1 formats (sample) | initial format | n ≤ hi, 1 ≤ progress ≤ p, #B ≤ progress·E·s^400/H (graphSize), width ≤ progress·h², loadCap = progress·p^2001 | matches Pr/Format.lean | none |
| 3.2(i) and its Check | one self-looped position, width 1 | [y_out = y_in]: eval 2 = 2^1; (−1)^(y_out): 1 − 1 = 0 | holds | none |
| 3.4(i) far exponents | limit 0, eval 1 | exponent −aim: 2^(−aim) ≈_aim 0; exponent aim − 1: \|2^(aim−1) − 2^aim·d\| ≥ 2^(aim−1) > 2^(−aim) | sharp, as its Check says | none |
| 3.5 seed | loads 12·2^bl | Σ load ≤ 12·E·s^400, potential ≤ 18M·E·s^400 ≤ E·s^500; H/q = 2^(20·dp) = 2^hi slices | holds | none |
| 4.1 empty-tile Check | one ticket, widths 0 | Σ cash = 1 = tv; one-term Bal at mass 0 (\|1\| ≤ 1, 1 ∈ ℤ); 0 ≤ x + 0 + N·0 + tax | holds | none |
| 4.2 quotes (sample) | shape market: costs > 0; mark 0 | marked-wire clause void; x + 0·y = x; demand wire body → exit as in Pr/Sale.lean order, quote | matches library | none |
| 4.3 honest sellers | any capacity C, and cap | forms with w = b = C ≥ N·mass, tax·mass; library seller takes any J and capacity | holds; filed cap is a case | none |
| 5.2 signed digits | m = 0, 1, 2 | m = 1: −1, 0, 1, not 2; m = 2: 1 = 1 + 2·0 = −1 + 2·1; BCBA §4.4(ii) at m − 1: \|z\| ≤ 2^m − 1 | holds | none |
| 6.1 auction (sample) | N = 0, W = 1, L = 1, ζ = 0 | risk(0, 1) = 3, risk(N, 0) = 0; budget ≥ 2; hypotheses as Pr/Auction.lean cut (low, high) | matches library | none |
| 7.4 rad bounds | loads ≤ p^2002 | port total ≤ H·p^2002 ≤ H²; score ≤ 3p^4009 < p^4010; bank ≤ H·p^2010 ≤ H² < H⁸ (2010·M·S ≤ 10·S²) | holds | none |
| 7.5 survey jobs (sample) | sizes at a scale | laps ≤ 2^(lo+20dp) ≤ q/p^300 = 2^(lo+1700dp); queries ≤ p³·p^128 ≤ p^256; #K = 2#D + N₀ ≤ p^32 | matches Pr/Survey.lean surveyor, survey_uses | none |
| 8.3 piles | τ ≤ p, loads ≤ p^2002 | box mass ≤ τ·p^2002; pile ≤ 3τ²·loadCap; cell ≤ 3τ³·loadCap ≤ next loadCap ≤ p^2002; 2·pile < p^2040 | holds | none |
| 8.4 one layer (sample) | n + 3 ≤ p | Pr/Layer.lean layer: some s′ : Stock t.next with Advance(stage at before, limit; stage at after, next; n, 3) | matches library | none |
| 8.5 one step (sample, headline) | x = E/r^4000 | goal = 128rE + x ≤ r^4002·x (r ≥ 257); risk ≤ (2τ + 3)·x; L·(budget + 1) > r^9991·x | holds; hypotheses as Pr/Step.lean step | none |
| 9.1 Tuned, Compressed (sample) | last = 0 | factor 1/4, steps = cycles = 501·S; Θ = Tune.complexity; Compressed asks n + 2 ≤ p | matches Pr/Tune.lean, Pr/Compressed.lean | none |
| 9.2 iteration | First, Advance | target·s^501 ≥ E·s^500 (s ≥ 2r^4000, s ≤ E); 100τ·steps ≤ 50100τ²·S ≤ M·S = dp | holds | none |
| 9.3 press, compression (sample, headline) | steps ≤ 501·S·M | n = 1 + 3·steps; n + 2 ≤ 1503·S·M + 3 ≤ 2^(M·S) = p | holds; inner step of compressed | none |
| 9.4 library form (sample) | k = 0; k ≥ 1 | strategy class needs n = k + 1 > 0, always; Large_0 trivial; armed, compressed take ¬Flat(k + 1) | matches library | none |
| 9.5 under meshes (sample) | strategy as data | armed uses exists_strategy only to obtain s; nothing else depends on the flat | holds at every k | none |
| 10.1 indexed stage (sample) | \|exp\| = aim + target | fit excludes it (strict); 3.4(i) discards \|exp\| ≥ aim + target; Pr/Index.lean stage, fit | matches, complementary | none |
| 10.3 quota, precision | n < p | r^1000·(p^(−4) + r^(−1500) + r^(−1100)) ≤ 1; qual(n) ≥ 31rE ≥ 10rE as p ≤ rE | holds | none |
| 10.4 feedback at one scale (sample) | n + 2 ≤ p | fl(n) + strip ≤ T²/p^12 ≤ T²/r^2000; #B ≤ p·s^400·E/H ≤ 2k·p^7·E/H = #pages·strip | holds; Pr/Finale.lean feedback | none |
| 11.1 feedback class (sample, headline) | k = 0 | FeedbackAPI asks 1 ≤ k and ¬Flat(k + 1); Large_0(Q) holds for every Q | matches; k ≥ 1 unused | none |
| 11.2 under meshes (sample, headline) | (M) at 𝒞_ℚ | ArithmeticTensorProductFormulaPartVI §7.4(iv′) gives strategies for every cost; then 9.5, 10.4; hypothesis undecided, as 11.3 says | holds | none |
| Conventions, smaller family | 𝒞′ ⊂ 𝒞 | ArithmeticTensorProductFormulaPartVI §3.5: more quotes; §3.6: fewer fair fees; §3.8: soundness for 𝒞 gives it for 𝒞′ | sentence true | none |
| DecisionTreeComplexity §1.5 (addition) | leaf; two levels | eval_bind, cost_bind, length < 2^n (1 + 2(2^n − 1)), step iterate proved; `simp` alone fails; leaf-counting cost gives 1 + c ≠ c | true, not padding | none |
| §1.5 depth Check | node v (node v A (node w …)) B | depth 3; costs 2 (x v false) and 1; the path false-then-true at v unreachable | holds | none |
| `Suggested.lean` | elaboration; pins | no declaration; carriers of ArithmeticTensorProductFormulaPartIV §§1.1, 3.1, 6.1, 9.1 and PartVI absent from both pins | docstring accurate | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.1 | yes (#8033 head) | yes: pages n_pg = 2k·(P/q/T), exteriors, scratches of depth n_sc, taggable workers | |
| 1.2 | ArithmeticTensorProductFormulaPartIV §9.1 | yes (#8033 head) | yes: processors (2^(p^4096) states), dictionaries (keys of p^512 bits), jobs, uses, tasks, quota | |
| 1.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes (#8033 head) | yes: closeness ≈_z with (i) monotone, (ii) sums, (iii) shifts, (v) transitivity, (vi) far terms | |
| 1.3 | ArithmeticTensorProductFormulaPartIV §3.1 | yes (#8033 head) | yes: encodings, widths, Gates(f, k) | |
| 1.3 | ArithmeticTensorProductFormulaPartIV §3.3 | yes (#8033 head) | yes: cost rules (1)–(11), rule (11) ready encodings | |
| 1.3 | ArithmeticTensorProductFormulaPartIV §9.1 | yes (#8033 head) | yes: processors (2^(p^4096) states), dictionaries (keys of p^512 bits), jobs, uses, tasks, quota | |
| 1.4 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes: scales: free values, derived powers of two, k ≤ M | |
| 1.4 | ArithmeticTensorProductFormulaPartIV §2.1 | yes (#8033 head) | yes: closeness ≈_z with (i) monotone, (ii) sums, (iii) shifts, (v) transitivity, (vi) far terms | |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.3 | yes (#8033 head) | yes: cost rules (1)–(11), rule (11) ready encodings | |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.1 | yes (#8033 head) | yes: pages n_pg = 2k·(P/q/T), exteriors, scratches of depth n_sc, taggable workers | |
| 2.1 | ArithmeticTensorProductFormulaPartIV §9.1 | yes (#8033 head) | yes: processors (2^(p^4096) states), dictionaries (keys of p^512 bits), jobs, uses, tasks, quota | |
| 2.1 | DecisionTreeComplexity §1.5 | yes (this pull request) | yes: trees with values in any set; (a) grafting, (b) < 2^n subtrees, (c) run through a pool | |
| 2.2 | ArithmeticTensorProductFormulaPartIV §9.1 | yes (#8033 head) | yes: processors (2^(p^4096) states), dictionaries (keys of p^512 bits), jobs, uses, tasks, quota | |
| 2.2 | DecisionTreeComplexity §1.5 | yes (this pull request) | yes: trees with values in any set; (a) grafting, (b) < 2^n subtrees, (c) run through a pool | |
| 2.4 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes: scales: free values, derived powers of two, k ≤ M | |
| 2.4 | ArithmeticTensorProductFormulaPartIV §9.1 | yes (#8033 head) | yes: processors (2^(p^4096) states), dictionaries (keys of p^512 bits), jobs, uses, tasks, quota | |
| 3.1 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes: scales: free values, derived powers of two, k ≤ M | |
| 3.1 | ArithmeticTensorProductFormulaPartIV §3.1 | yes (#8033 head) | yes: encodings, widths, Gates(f, k) | |
| 3.2 | ArithmeticTensorProductFormulaPartVI §1.2 | yes (#8020 head) | yes: frames, fabrics, good fabrics, send maps | |
| 3.2 | ArithmeticTensorProductFormulaPartVI §1.3 | yes (#8020 head) | yes: load, W, potential; (i) Σ load = 2W, (ii) W ≤ potential | |
| 3.3 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes: scales: free values, derived powers of two, k ≤ M | |
| 3.3 | ArithmeticTensorProductFormulaPartIV §6.1 | yes (#8033 head) | yes: pages n_pg = 2k·(P/q/T), exteriors, scratches of depth n_sc, taggable workers | |
| 3.4 | ArithmeticTensorProductFormulaPartIV §2.1 | yes (#8033 head) | yes: closeness ≈_z with (i) monotone, (ii) sums, (iii) shifts, (v) transitivity, (vi) far terms | |
| 3.4 | ArithmeticTensorProductFormulaPartIV §3.1 | yes (#8033 head) | yes: encodings, widths, Gates(f, k) | |
| 3.4 | ArithmeticTensorProductFormulaPartVI §1.2 | yes (#8020 head) | yes: frames, fabrics, good fabrics, send maps | |
| 3.4 | ArithmeticTensorProductFormulaPartVI §1.3 | yes (#8020 head) | yes: load, W, potential; (i) Σ load = 2W, (ii) W ≤ potential | |
| 3.5 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes: scales: free values, derived powers of two, k ≤ M | |
| 3.5 | ArithmeticTensorProductFormulaPartIV §2.1 | yes (#8033 head) | yes: closeness ≈_z with (i) monotone, (ii) sums, (iii) shifts, (v) transitivity, (vi) far terms | |
| 3.5 | ArithmeticTensorProductFormulaPartIV §3.1 | yes (#8033 head) | yes: encodings, widths, Gates(f, k) | |
| 3.5 | ArithmeticTensorProductFormulaPartIV §6.3 | yes (#8033 head) | yes: prepared networks, unlanings, coeff_g, g(υ, x) | |
| 3.5 | ArithmeticTensorProductFormulaPartVI §1.2 | yes (#8020 head) | yes: frames, fabrics, good fabrics, send maps | |
| 3.5 | ArithmeticTensorProductFormulaPartVI §1.3 | yes (#8020 head) | yes: load, W, potential; (i) Σ load = 2W, (ii) W ≤ potential | |
| 4.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes (#8033 head) | yes: Bal_(L,H,m), (i) cut, (ii)–(v) transfer, products, one term, sums | |
| 4.1 | ArithmeticTensorProductFormulaPartIV §10.2 | yes (#8033 head) | yes: keys (widths ≤ w, exponent ∈ ℤ(b), counters ≤ b), forms, tickets | |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes (#8020 head) | yes: markets (costs > 0, connected), shapes S, A, R, L, C, T | |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes (#8020 head) | yes: layouts, plans, patterns, boxes, cells, pulls | |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.6 | yes (#8020 head) | yes: fees, fairness with constants (A, B) | |
| 4.2 | ArithmeticTensorProductFormulaPartIV §10.1 | yes (#8033 head) | yes: markets, requests, quotes (marked wires ≤ y, mark allowance μ) | |
| 4.2 | ArithmeticTensorProductFormulaPartVI §3.1 | yes (#8020 head) | yes: markets (costs > 0, connected), shapes S, A, R, L, C, T | |
| 4.2 | ArithmeticTensorProductFormulaPartVI §3.5 | yes (#8020 head) | yes: 𝒞-quotes; at 𝒞_ℚ the family's quote | |
| 4.3 | ArithmeticTensorProductFormulaPartIV §2.2 | yes (#8033 head) | yes: Bal_(L,H,m), (i) cut, (ii)–(v) transfer, products, one term, sums | |
| 4.3 | ArithmeticTensorProductFormulaPartIV §10.2 | yes (#8033 head) | yes: keys (widths ≤ w, exponent ∈ ℤ(b), counters ≤ b), forms, tickets | |
| 4.3 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (#8033 head) | yes: sound forms (total, balance, widths, price), Offers, stamp class | |
| 4.3 | ArithmeticTensorProductFormulaPartVI §3.5 | yes (#8020 head) | yes: 𝒞-quotes; at 𝒞_ℚ the family's quote | |
| 4.3 | ArithmeticTensorProductFormulaPartVI §3.6 | yes (#8020 head) | yes: fees, fairness with constants (A, B) | |
| 5.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes (#8020 head) | yes: layouts, plans, patterns, boxes, cells, pulls | |
| 5.1 | ArithmeticTensorProductFormulaPartVI §3.3 | yes (#8020 head) | yes: valid patterns | |
| 5.1 | ArithmeticTensorProductFormulaPartVI §3.7 | yes (#8020 head) | yes: kept widths, best mode, piles, outcomes | |
| 5.2 | BooleanCircuitsAndBitArithmetic §4.4 | yes (#7729 head) | yes: (ii) strings of length m + 1 represent exactly |z| ≤ 2^(m+1) − 1 | |
| 6.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes (#8033 head) | yes: Bal_(L,H,m), (i) cut, (ii)–(v) transfer, products, one term, sums | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §1.2 | yes (#8020 head) | yes: frames, fabrics, good fabrics, send maps | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §1.3 | yes (#8020 head) | yes: load, W, potential; (i) Σ load = 2W, (ii) W ≤ potential | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes (#8020 head) | yes: markets (costs > 0, connected), shapes S, A, R, L, C, T | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes (#8020 head) | yes: layouts, plans, patterns, boxes, cells, pulls | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.3 | yes (#8020 head) | yes: valid patterns | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.5 | yes (#8020 head) | yes: 𝒞-quotes; at 𝒞_ℚ the family's quote | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.6 | yes (#8020 head) | yes: fees, fairness with constants (A, B) | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.7 | yes (#8020 head) | yes: kept widths, best mode, piles, outcomes | |
| 7.1 | ArithmeticTensorProductFormulaPartVI §1.5 | yes (#8020 head) | yes: repacking along an additive bijection; (iv) keeps goodness, W, potentials | |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.3 | yes (#8020 head) | yes: mixers of type (n, h, k, l) | |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.5 | yes (#8020 head) | yes: short deck of N = (n + l + 1)·2^k mixers, numbered from 1 | |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.6 | yes (#8020 head) | yes: dispersion and centred dispersion | |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.7 | yes (#8020 head) | yes: scores, banks; (v) least bank gives a mixed repacking | |
| 7.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes (#8020 head) | yes: markets (costs > 0, connected), shapes S, A, R, L, C, T | |
| 7.1 | ArithmeticTensorProductFormulaPartVI §3.4 | yes (#8020 head) | yes: stencils, walks, moves | |
| 7.2 | ArithmeticTensorProductFormulaPartVI §1.3 | yes (#8020 head) | yes: load, W, potential; (i) Σ load = 2W, (ii) W ≤ potential | |
| 7.2 | ArithmeticTensorProductFormulaPartVI §1.4 | yes (#8020 head) | yes: packet errors, loss, mixed fabrics | |
| 7.2 | ArithmeticTensorProductFormulaPartVI §3.3 | yes (#8020 head) | yes: valid patterns | |
| 7.2 | ArithmeticTensorProductFormulaPartVI §3.6 | yes (#8020 head) | yes: fees, fairness with constants (A, B) | |
| 7.2 | ArithmeticTensorProductFormulaPartVI §3.7 | yes (#8020 head) | yes: kept widths, best mode, piles, outcomes | |
| 7.3 | ArithmeticTensorProductFormulaPartIV §4.2(iv) | yes (#8033 head) | yes: batched lookup d ∘ a with its gate count | |
| 7.3 | ArithmeticTensorProductFormulaPartVI §1.5 | yes (#8020 head) | yes: repacking along an additive bijection; (iv) keeps goodness, W, potentials | |
| 7.3 | ArithmeticTensorProductFormulaPartVI §2.6 | yes (#8020 head) | yes: dispersion and centred dispersion | |
| 7.3 | ArithmeticTensorProductFormulaPartVI §2.7 | yes (#8020 head) | yes: scores, banks; (v) least bank gives a mixed repacking | |
| 7.3 | ArithmeticTensorProductFormulaPartVI §3.4 | yes (#8020 head) | yes: stencils, walks, moves | |
| 7.4 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes: scales: free values, derived powers of two, k ≤ M | |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.2 | yes (#8020 head) | yes: frames, fabrics, good fabrics, send maps | |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.3 | yes (#8020 head) | yes: load, W, potential; (i) Σ load = 2W, (ii) W ≤ potential | |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.4 | yes (#8020 head) | yes: packet errors, loss, mixed fabrics | |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.5 | yes (#8020 head) | yes: repacking along an additive bijection; (iv) keeps goodness, W, potentials | |
| 7.4 | ArithmeticTensorProductFormulaPartVI §2.6 | yes (#8020 head) | yes: dispersion and centred dispersion | |
| 7.4 | ArithmeticTensorProductFormulaPartVI §2.7 | yes (#8020 head) | yes: scores, banks; (v) least bank gives a mixed repacking | |
| 7.4 | ArithmeticTensorProductFormulaPartVI §3.4 | yes (#8020 head) | yes: stencils, walks, moves | |
| 7.5 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes: scales: free values, derived powers of two, k ≤ M | |
| 7.5 | ArithmeticTensorProductFormulaPartVI §1.5 | yes (#8020 head) | yes: repacking along an additive bijection; (iv) keeps goodness, W, potentials | |
| 7.5 | ArithmeticTensorProductFormulaPartVI §2.6 | yes (#8020 head) | yes: dispersion and centred dispersion | |
| 7.5 | ArithmeticTensorProductFormulaPartVI §2.7 | yes (#8020 head) | yes: scores, banks; (v) least bank gives a mixed repacking | |
| 8.1 | ArithmeticTensorProductFormulaPartIV §4.2(iv) | yes (#8033 head) | yes: batched lookup d ∘ a with its gate count | |
| 8.3 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes: scales: free values, derived powers of two, k ≤ M | |
| 8.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes (#8033 head) | yes: closeness ≈_z with (i) monotone, (ii) sums, (iii) shifts, (v) transitivity, (vi) far terms | |
| 8.3 | ArithmeticTensorProductFormulaPartVI §3.6 | yes (#8020 head) | yes: fees, fairness with constants (A, B) | |
| 8.4 | ArithmeticTensorProductFormulaPartIV §3.3 | yes (#8033 head) | yes: cost rules (1)–(11), rule (11) ready encodings | |
| 8.4 | ArithmeticTensorProductFormulaPartIV §9.1 | yes (#8033 head) | yes: processors (2^(p^4096) states), dictionaries (keys of p^512 bits), jobs, uses, tasks, quota | |
| 8.5 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes: scales: free values, derived powers of two, k ≤ M | |
| 8.5 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (#8033 head) | yes: sound forms (total, balance, widths, price), Offers, stamp class | |
| 8.5 | ArithmeticTensorProductFormulaPartVI §3.8 | yes (#8020 head) | yes: (d) sound moves with C, (e) strategies, #D_0 ≥ 6, factors 1 and 1/4, (f) strategy class at n > 0 | |
| 9.1 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes: scales: free values, derived powers of two, k ≤ M | |
| 9.1 | ArithmeticTensorProductFormulaPartIV §6.3 | yes (#8033 head) | yes: prepared networks, unlanings, coeff_g, g(υ, x) | |
| 9.1 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (#8033 head) | yes: sound forms (total, balance, widths, price), Offers, stamp class | |
| 9.1 | ArithmeticTensorProductFormulaPartVI §3.8 | yes (#8020 head) | yes: (d) sound moves with C, (e) strategies, #D_0 ≥ 6, factors 1 and 1/4, (f) strategy class at n > 0 | |
| 9.2 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes: scales: free values, derived powers of two, k ≤ M | |
| 9.2 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (#8033 head) | yes: sound forms (total, balance, widths, price), Offers, stamp class | |
| 9.3 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes: scales: free values, derived powers of two, k ≤ M | |
| 9.4 | ArithmeticTensorProductFormulaPartIV §1.2 | yes (#8033 head) | yes: Large_k, four nested eventualities; (i) conjunction, monotone | |
| 9.4 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (#8033 head) | yes: sound forms (total, balance, widths, price), Offers, stamp class | |
| 9.4 | ArithmeticTensorProductFormulaPartVI §3.8 | yes (#8020 head) | yes: (d) sound moves with C, (e) strategies, #D_0 ≥ 6, factors 1 and 1/4, (f) strategy class at n > 0 | |
| 9.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes (#7833 head) | yes: flats over ℚ, (F_d) | |
| 9.4 | ArithmeticTensorPricesPartII §8.4 | yes (#6991 head) | yes: dual-test prices over K, wire pseudometric d_p | |
| 9.5 | ArithmeticTensorProductFormulaPartIV §1.2 | yes (#8033 head) | yes: Large_k, four nested eventualities; (i) conjunction, monotone | |
| 9.5 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (#8033 head) | yes: sound forms (total, balance, widths, price), Offers, stamp class | |
| 9.5 | ArithmeticTensorProductFormulaPartVI §3.8 | yes (#8020 head) | yes: (d) sound moves with C, (e) strategies, #D_0 ≥ 6, factors 1 and 1/4, (f) strategy class at n > 0 | |
| 9.5 | ArithmeticTensorProductFormulaPartVI §7.1 | yes (#8020 head) | yes: (M_𝒞) and (M) at 𝒞_ℚ; Remark leaves the conclusion to this roadmap | |
| 9.5 | ArithmeticTensorProductFormulaPartVI §7.4 | yes (#8020 head) | yes: (iv′) under (M) every cost has a strategy for 𝒞_ℚ | |
| 10.3 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes: scales: free values, derived powers of two, k ≤ M | |
| 10.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes (#8033 head) | yes: closeness ≈_z with (i) monotone, (ii) sums, (iii) shifts, (v) transitivity, (vi) far terms | |
| 10.3 | ArithmeticTensorProductFormulaPartIV §3.3 | yes (#8033 head) | yes: cost rules (1)–(11), rule (11) ready encodings | |
| 10.3 | ArithmeticTensorProductFormulaPartIV §6.3 | yes (#8033 head) | yes: prepared networks, unlanings, coeff_g, g(υ, x) | |
| 10.3 | ArithmeticTensorProductFormulaPartIV §9.1 | yes (#8033 head) | yes: processors (2^(p^4096) states), dictionaries (keys of p^512 bits), jobs, uses, tasks, quota | |
| 10.4 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes: scales: free values, derived powers of two, k ≤ M | |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.1 | yes (#8033 head) | yes: pages n_pg = 2k·(P/q/T), exteriors, scratches of depth n_sc, taggable workers | |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.2 | yes (#8033 head) | yes: commands and plans p(w, x) | |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.3 | yes (#8033 head) | yes: prepared networks, unlanings, coeff_g, g(υ, x) | |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.4 | yes (#8033 head) | yes: Feedback(c) | |
| 10.4 | ArithmeticTensorProductFormulaPartIV §9.4 | yes (#8033 head) | yes: Deploy(c) at every scale; deployment class | |
| 10.5 | ArithmeticTensorProductFormulaPartIV §9.4 | yes (#8033 head) | yes: Deploy(c) at every scale; deployment class | |
| 11.1 | ArithmeticTensorProductFormulaPartIV §1.2(i) | yes (#8033 head) | yes: Large_k closed under conjunction and implication | |
| 11.1 | ArithmeticTensorProductFormulaPartIV §8.1 | yes (#8033 head) | yes: the feedback class (F), status naming this roadmap | |
| 11.1 | ArithmeticTensorProductFormulaPartIV §9.4 | yes (#8033 head) | yes: Deploy(c) at every scale; deployment class | |
| 11.1 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (#8033 head) | yes: sound forms (total, balance, widths, price), Offers, stamp class | |
| 11.1 | ArithmeticTensorProductFormulaPartVI §3.8 | yes (#8020 head) | yes: (d) sound moves with C, (e) strategies, #D_0 ≥ 6, factors 1 and 1/4, (f) strategy class at n > 0 | |
| 11.2 | ArithmeticTensorProductFormulaPartIV §1.2(i) | yes (#8033 head) | yes: Large_k closed under conjunction and implication | |
| 11.2 | ArithmeticTensorProductFormulaPartIV §9.4 | yes (#8033 head) | yes: Deploy(c) at every scale; deployment class | |
| 11.2 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (#8033 head) | yes: sound forms (total, balance, widths, price), Offers, stamp class | |
| 11.2 | ArithmeticTensorProductFormulaPartVI §6.1 | yes (#8020 head) | yes: 𝒞-meshes: connected involutions, centre property at 3 | |
| 11.2 | ArithmeticTensorProductFormulaPartVI §7.1 | yes (#8020 head) | yes: (M_𝒞) and (M) at 𝒞_ℚ; Remark leaves the conclusion to this roadmap | |
| 11.2 | ArithmeticTensorProductFormulaPartVI §7.4 | yes (#8020 head) | yes: (iv′) under (M) every cost has a strategy for 𝒞_ℚ | |

Downstream use: 11.1, the feedback class (stated as (F) by ArithmeticTensorProductFormulaPartIV §8.1, consumed by ArithmeticTensorProductFormulaPartIX §2.2(c)), 7 clauses: strategy class → ArithmeticTensorProductFormulaPartVI §3.8(f); stamp class → ArithmeticTensorProductFormulaPartIV §10.3(f); deployment class → ArithmeticTensorProductFormulaPartIV §9.4; k ≥ 1 and no flat over ℚ on ℝ^(k+1) → ArithmeticTensorProductFormulaPartIII §2.1 with ArithmeticTensorPricesPartII §8.4; Large_k → ArithmeticTensorProductFormulaPartIV §1.2; Feedback → ArithmeticTensorProductFormulaPartIV §6.4 (with §§6.1–6.3 and 2.1); route → 9.4 and 10.4 here.

Downstream use: 11.2, the form under meshes (left to this roadmap by the Remark of ArithmeticTensorProductFormulaPartVI §7.1), 6 clauses: (M) → ArithmeticTensorProductFormulaPartVI §7.1 with the 𝒞-meshes of its §6.1 at 𝒞_ℚ; strategies for every cost under (M) → ArithmeticTensorProductFormulaPartVI §7.4(iv′); stamp class → ArithmeticTensorProductFormulaPartIV §10.3; deployment class → ArithmeticTensorProductFormulaPartIV §9.4; every k, Large_k(Feedback) → ArithmeticTensorProductFormulaPartIV §§1.2 and 6.4; route → 9.5 and 10.4 here. In Lean neither is statable: scales, Gates, dictionaries, fabrics and dual-test prices are in neither pin, and ArithmeticTensorProductFormulaPartIV and PartVI are not on main; the module docstring says so.

Downstream use: 1.4, composition (headline used by 9.2 and 10.4), 4 clauses: stages and drafts → 1.3 (ArithmeticTensorProductFormulaPartIV §§2.1, 3.1, 3.3, 9.1); tapes → 1.1 (ArithmeticTensorProductFormulaPartIV §6.1); reservation → 1.2 (ArithmeticTensorProductFormulaPartIV §9.1); cost rules → ArithmeticTensorProductFormulaPartIV §3.3.

Overlap check: read ArithmeticTensorProductFormulaPartVI, ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartVIII, BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalizationPartV, CommunicationComplexity, ComparisonSortingAndSelection, ArithmeticTensorPrices; nothing shared. ArithmeticTensorProductFormulaPartVI owns the geometric half and ArithmeticTensorProductFormulaPartIV the specification, both cited; the tapes and advance stages of ArithmeticTensorProductFormulaPartVIII are its own objects (its Conventions), distinct from Layer 1's; decision trees with values in any set have one owner, DecisionTreeComplexity §1.5, with `TauCeti.CompTree` as its comparison case.

- Locators: the 15 sampled sections against 22 OAI26lib files at 25d68c0 (Press/Tree, Scan, Check, Validator, Format, Lane, Table, Sale, Auction, Survey, Protocol, Layer, Step, Tune, Technique, Iteration, Compressed, Index, Finale, Stock, FeedbackAPI, Result); 14 Layer 12 locators in ATG (pp. 35–72) and OAI26 (pp. 63, 68–69), all correct.
- Library at the pins: `TauCeti.DecisionTree` (Combinatorics/DecisionTree/Basic.lean), `TauCeti.CompTree` with `bind`, `eval_bind`, `cost_bind` (Combinatorics/ComparisonTree/Basic.lean); nine Mathlib names of the README checked with `#check`; no dual-test price, scale or valued decision tree in Tau Ceti or Mathlib.
- Cross-roadmap citations: 136 *Needs* citations resolved (table above); the prose citations of ArithmeticTensorProductFormulaPartIX §§2.1, 2.2(c) and its Remark (i) checked against its accepted design on the board.
- Automatic checks: the gate reports every key 0 (OK); the dependency check prints `depcheck: 87 roadmaps, 353 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s) against b475b9e13469`.
- Elaboration: `Suggested.lean` elaborates with no output (no declaration); DecisionTreeComplexity's `Suggested.lean` elaborates with `sorry` warnings only; its four new theorems were proved in Lean on a copy of the declarations, and `simp` alone does not close `eval_bind`.
- Filed text: 12 sections compared (board issue 40869); departures: none. The mesh of filed §11(ii) is carried as corrected after the first red-team round's F01, which I checked against that finding; statuses and citations are as filed.
- Beyond the filed text: 9.3 and 10.5 as sections of their own, 4.3 and 6.1 for every capacity (the filed cap a case), the Checks and the comparison with comparison trees; each reviewed above.

Source independence: 37 passages compared with 3 sources (statements and docstrings of 22 library files; ATG Lemmas 9.2, 10.1, 11.1, Sections 9.1, 10.1, 10.6, 10.7, 15.3, 15.4 and display (15.2); OAI26 Theorem 13.1 and Lemma 13.3), none shared beyond formulas; largest share OAI26lib, 42 of 44 Locators lines; contents compared with the Press folder's files: independent, the layer order forced by the *Needs* (2 on 1.2; 3 on 1.1, 1.3, 2.4; 4 on 3.2; 5 on 4.1; 6 on 5.1, 5.3; 7 on 4.1, 6.1; 8 on 7.1–7.5; 9 on 8.5; 10 on 9.1; 11 on 9.4, 10.4).

Research link: Layers 9–11 prove the feedback class (F) of the induction on the dimension in OpenAI's arithmetic tensor geometry programme, the counterpart of ATG Lemma 10.1 (p. 39) and OAI26 Theorem 13.1 (p. 63); ArithmeticTensorProductFormulaPartIX uses it for flats over ℚ in every dimension toward the family's end goals (README Summary; ATG pp. 37–39).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): OAI26lib (openai/math, unrefereed) carries 1.4, 8.5, 10.4 and 11.1 as declarations and 9.3, 9.5, 10.5 and 11.2 as steps of those proofs with the strategy as data; field: mathematics; sources' author OpenAI, no match with CBirkbeck; serves the family's induction on the dimension.

## Not verifiable

- ArithmeticTensorProductFormulaPartV has only a filed target and design reviews on the board, no design text; the prose ids §§1.3(vi), 2.3(e), 6.1 and 6.4(e) in 11.2, 11.3 and the scope list were matched against the numbering its design reviews use and its filed targets F1, F5 and F7.

## Source issues

- none

## For the human reviewers

- none
