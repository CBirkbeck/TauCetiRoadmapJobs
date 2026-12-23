# Review of ArithmeticTensorProductFormulaPartVII (pull request #8104 at bb06fbe)
**Verdict:** accepted

**Summary.** Accepted, with no finding: the head is the one the previous review read, and a new sample of fifteen sections agrees with the OpenAI library at commit 25d68c0. All 136 supplier citations on the *Needs* lines resolve, at the suppliers' present heads, to sections that state what is used. The four theorems of the supplier addition DecisionTreeComplexity §1.5 are true (proved in Lean on a copy). There are two small corrections, both about the pull request's description, and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The description does not say that `Suggested.lean` declares nothing, nor that the supplier addition changes DecisionTreeComplexity's `Suggested.lean`.

A reader of "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" expects statements in the file, and "nothing else in those folders changes" reads as if the supplier's Lean file were untouched. At this head `TauCetiRoadmap/ArithmeticTensorProductFormulaPartVII/Suggested.lean` has no declaration (its docstring names each headline with the carriers it lacks), so "`sorry` as the only warning" has nothing to refer to there; and `TauCetiRoadmap/DecisionTreeComplexity/Suggested.lean` gains the inductive type `ValuedDecisionTree`, five definitions and four theorems after the end of its namespace.

This was raised in the previous review and stands, the head and the description being unchanged. The two sentences could read: "`Suggested.lean` declares nothing: no headline is statable at the pins, and its docstring names each with what it lacks. Supplier addition: DecisionTreeComplexity §1.5 (decision trees with values in any set), at the end of its Layer 1, with its declarations appended to that roadmap's `Suggested.lean`."

## C02 — The description names the family's three end goals but not what this part proves or the roadmap through which it serves them.

The description opens with the end goals of the family and then turns to the files, so a reader cannot tell what Part VII contributes. The README's Summary gives it: this part proves the feedback class (for k ≥ 1, if ℝ^(k+1) carries no flat over ℚ, the feedback property holds at all large scales of dimension k), which is one input of the induction on the dimension in ArithmeticTensorProductFormulaPartIX, and that roadmap is the one that reaches the end goals. One sentence after the first paragraph would do: "This part completes the press and proves the feedback class, an input of the induction on the dimension of ArithmeticTensorProductFormulaPartIX, through which it serves these goals."

## N01 — Several letters, and the word "slot", each name two objects, but the Conventions record the double use only of H and of lo/hi.

The letter k is the scale's dimension in 1.4 and 10.4 but the pack size in Layers 4–8; s is a stage or a stock (1.3, 8.1) and the scale's s (s^400 in 3.1); p is the scale's p and a price in the route of 4.2; r is the scale's r, a report (2.4) and the exponent of (M) (11.2); a "slot" is a slot of keys (1.2) and a slot of 𝔽₂^k in a layout (4.1). A line in the Conventions, as for H, would help. Raised in the previous review; it stands.

## N02 — The route of 8.2 runs clause for clause beside the library's one-sentence comment on the same proof.

The route of 8.2 (line 601) says which job forces which data, in three clauses; the comment above the declaration `correct` in OAI26lib Pr/Layer.lean has the same three clauses in the same order with the same verb. The order is the proof's own (the cashier needs the pattern, the builder the box file) and the longest run of shared consecutive words is two, so this is not a copied passage; it is the one sentence of the 47 passages compared that sits this close. It would read as the roadmap's own if it said what each job checks, for example: "The summary is the only report the survey jobs accept (7.5), and it fixes the pattern. Given the pattern, the cashier jobs accept only a box file of valid tickets with its invoice, and the builder jobs only the cell file and the returns built from that box file."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 tapes (sample) | I = ∅; one bit used twice for {0,1}² | fee 0: 2^vol scratches read the element; shared bit: 01 read by 0 scratches, not 2^(vol−2); library Tape.fiber, Tape.fee_le | matches library | none |
| 1.2 slots, reservation (sample) | [l, l); l > h; A = ∅; n < p | [l, l): every dictionary; l > h: none; `Nat.clog 2 0 = 0` by `simp`; dedicate asks clog ≤ p^500 | matches library | none |
| 1.3 identity draft | λ = 0 | width 0 ≤ 0; 0 tests; gates 0·charge − 1 = 0, a free map; audit = empty product 1 = [true] | holds | none |
| 1.4 composition (headline) | n, l ≥ 1; l = 0 | (n·ch − 1) + (l·ch − 1) + 1 = (n + l)·ch − 1; aim − 2E ≥ qual(n); l = 0: n·ch gates | holds; library Run.trans has 0 < l, n + l ≤ p | none |
| 1.4 bounds by hand | n ≤ p, k ≤ M ≤ p | width ≤ n·(E/H)·2^(10⁹·dp) ≤ E; fee ≤ 2k(P/q/T)·n·(T²/p^13)·q ≤ 2p²·E/p^13 ≤ E | holds | none |
| 2.3 scans (sample) | A = C = 𝔽₂, bits 1, 0, 1, ℓ = 1 | bound (1 + 2·#I)·2; sum 0, output 1 − 2·0 = 1; library scan: (1 + #I·2^limit)·#B ≤ 2^stateBits, times ≤ limit, Σ ≤ 8·ar·q | matches library | none |
| 3.1 formats (sample) | initial format | n ≤ hi, 1 ≤ progress ≤ p, #B ≤ progress·graphSize (= E·s^400/H), width ≤ progress·h², #D ≤ M, #J ≤ progress, loadCap = progress·p^2001 | matches Format | none |
| 3.4(i) far exponents | limit 0, eval 1 | exponent −aim: 2^(−aim) ≈_aim 0; aim − 1: \|2^(aim−1) − 2^aim·d\| ≥ 2^(aim−1) > 2^(−aim) | sharp | none |
| 3.5 seed (sample) | loads 12·2^bl; six directions | Seed.start: a, b ≤ M, limit ≥ E·s^500, Dir = Fin 6 ↪ D, Advance(origin, stage; 0, 1); H/q = p^20 = 2^hi slices | matches library | none |
| 5.1 raw row (sample) | pile of a node | mass + 2·Σ widths; raw_good, W_eq (kept width of the best mode), outcome, exchange (needs OK sheets) | matches Exchange, Transfer | none |
| 5.2 signed digits (sample) | m = 0, 1, 2 | m = 1: −1, 0, 1, not 2 = 2^1; m = 2: 1 = 1 + 2·0 = −1 + 2·1; m = 0: both sides 0 or 2^0·eval | holds; digits_exist asks \|z\| < 2^n | none |
| 5.3 digits of the raw row (sample) | one cell | product of node tables ≤ 2^pile, ≤ 2^pile bundle assignments: \|sign\| ≤ 2^(2·pile); library asks pile·2 < n | matches gate_bound, next | none |
| 6.1 risk | N = 0, W = 1, L = 1, ζ = 0 | risk = 1 + 1·2 = 3; first clause gives budget ≥ 2, second H·(budget + 1) ≥ 3 | holds | none |
| 7.1 turns (sample) | next format | 2^k ≤ τ ≤ M, n = h + k; rounds = (n + l + 1)·2^k; next bases B × L, sockets C × 𝔽₂^k × J | matches Turn, Turn.next | none |
| 7.2 protocols (sample) | fields of Protocol | N ≤ τ, tax ≤ p, limit, budget ≤ E·p; goal = aim + (aim + limit); bound with Σ counters ≤ 2·budget | matches Protocol | none |
| 7.4 rad bounds | loads ≤ p^2002 | score ≤ 3p·p·p·p²·p^4004 = 3p^4009 < p^4010; bank ≤ (H/p^2000)·p^4010 = H·p^2010 ≤ H² (S ≥ 201·M) | holds | none |
| 7.5 survey jobs (sample) | sizes at a scale | laps 2^(h+lo) ≤ 2^(lo+20dp) ≤ 2^(lo+1700dp) = q/p^300; N₀·2^k·p^128 ≤ p^131 ≤ p^256; #K = 2#D + N₀ ≤ p^32 | matches surveyor, verified, survey_uses | none |
| 8.2 audit (sample) | three validators | staff: reserved in [n, n + 3) by two conjunctions; correct: audit = [legal] given the need and b = tape at u | matches Layer.correct | N02 |
| 8.3 piles | τ ≤ p | mass ≤ τ·p^2002; pile ≤ (2τ + 1)·τ·loadCap ≤ 3τ²·loadCap; cell ≤ 3τ³·loadCap ≤ next loadCap ≤ p^2002; 2·pile < p^2040 | holds | none |
| 8.5 one step (headline) | x = E/r^4000 | E ≤ 2r^4000·x; goal ≤ (256·r^4001 + 1)·x ≤ r^4002·x; risk = (2N + 3)·x; L·(budget + 1) > r^9991·x | holds; hypotheses as Step.step | none |
| 9.2 iteration (sample) | First, Advance, Cycle at last = 0 | target·s^501 ≥ E·s^500 (s ≥ 2r^4000); 100τ·steps ≤ 50100τ²·S ≤ M·S; x/4 + x/r⁶ ≤ x/2 | matches first, advance, cycle, finish | none |
| 9.3, 10.5 press at one scale (sample, headline) | steps ≤ 501·S·M | n = 1 + 3·steps, n + 2 ≤ p; compressed's per-scale step, then Finale.feedback (Compressed, Deploy ⇒ Feedback); deploy holds at every scale | holds | none |
| 10.4 placement | n + 2 ≤ p | (n + 1)·T²/p^13 ≤ T²/p^12 ≤ T²/r^2000; #pages·strip = 2k·p^7·E/H ≥ p·s^400·E/H ≥ #B | holds | none |
| 11.1 feedback class (headline) | k = 0; k ≥ 1 | FeedbackAPI: 1 ≤ k, ¬Flat(k + 1) ⇒ Large_k(Feedback); instance: compressed and DeployAPI.large, then feedback; scales have k ≥ 1 | matches; k ≥ 1 unused | none |
| 11.2 under meshes (headline) | (M) at 𝒞_ℚ | ArithmeticTensorProductFormulaPartVI §7.4(iv′) gives a strategy for every cost; armed uses the flat only in exists_strategy | holds; hypothesis undecided, as 11.3 says | none |
| 11.3 what each form gives (sample) | each named file | MeshAPI asks ¬Flat k; Technique from MeshAPI and Laws (batch_exists); Laws term set inside the Stamp instance; decoding in 2^24·(1 + n) gates | all as written | none |
| 11.3, where the flat occurs | every Press file outside Geo | Flat or fail (as a flat) in FeedbackAPI, Technique, Tune, Iteration, Result only | sentence true | none |
| DecisionTreeComplexity §1.5 (addition) | leaf; two levels; three levels on v, v, w | eval_bind, cost_bind, length + 1 ≤ 2^n, step iterate proved in Lean; one tactic closes none; depth 3, largest cost 2 | true, not padding | none |
| `Suggested.lean` | elaboration; the pins | no output, no declaration; no scale, Gates, processor or dual-test price in Mathlib or Tau Ceti | docstring accurate | C01 |
| Conventions, letters | k, s, p, r, "slot" | each used for two objects (1.4 and 7.1; 1.3 and 3.1; 4.2; 2.4 and 11.2; 1.2 and 4.1) | readable, unrecorded | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.1 | yes (its open head a9f7484) | yes: pages, exteriors, scratches, fetch, taggable workers | |
| 1.2 | ArithmeticTensorProductFormulaPartIV §9.1 | yes (its open head a9f7484) | yes: processors, dictionaries, jobs, uses, rosters, tasks, the quota clause | |
| 1.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes (its open head a9f7484) | yes: closeness ≈_z; (i) monotone in z, (ii) sums, (iii) shifts, (v) transitivity below both, (vi) far terms | |
| 1.3 | ArithmeticTensorProductFormulaPartIV §3.1 | yes (its open head a9f7484) | yes: encodings, width, Gates(f, k) | |
| 1.3 | ArithmeticTensorProductFormulaPartIV §3.3 | yes (its open head a9f7484) | yes: cost rules (1)–(11); (11) ready encodings at 1024·width | |
| 1.3 | ArithmeticTensorProductFormulaPartIV §9.1 | yes (its open head a9f7484) | yes: processors, dictionaries, jobs, uses, rosters, tasks, the quota clause | |
| 1.4 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (its open head a9f7484) | yes: scales: free values with 1 ≤ k ≤ M, derived powers of two, q divides H | |
| 1.4 | ArithmeticTensorProductFormulaPartIV §2.1 | yes (its open head a9f7484) | yes: closeness ≈_z; (i) monotone in z, (ii) sums, (iii) shifts, (v) transitivity below both, (vi) far terms | |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.3 | yes (its open head a9f7484) | yes: cost rules (1)–(11); (11) ready encodings at 1024·width | |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.1 | yes (its open head a9f7484) | yes: pages, exteriors, scratches, fetch, taggable workers | |
| 2.1 | DecisionTreeComplexity §1.5 | yes (this pull request) | yes: trees with values in any set; (a) grafting, (b) fewer than 2^n subtrees, (c) the run through a pool | |
| 2.1 | ArithmeticTensorProductFormulaPartIV §9.1 | yes (its open head a9f7484) | yes: processors, dictionaries, jobs, uses, rosters, tasks, the quota clause | |
| 2.2 | DecisionTreeComplexity §1.5 | yes (this pull request) | yes: trees with values in any set; (a) grafting, (b) fewer than 2^n subtrees, (c) the run through a pool | |
| 2.2 | ArithmeticTensorProductFormulaPartIV §9.1 | yes (its open head a9f7484) | yes: processors, dictionaries, jobs, uses, rosters, tasks, the quota clause | |
| 2.4 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (its open head a9f7484) | yes: scales: free values with 1 ≤ k ≤ M, derived powers of two, q divides H | |
| 2.4 | ArithmeticTensorProductFormulaPartIV §9.1 | yes (its open head a9f7484) | yes: processors, dictionaries, jobs, uses, rosters, tasks, the quota clause | |
| 3.1 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (its open head a9f7484) | yes: scales: free values with 1 ≤ k ≤ M, derived powers of two, q divides H | |
| 3.1 | ArithmeticTensorProductFormulaPartIV §3.1 | yes (its open head a9f7484) | yes: encodings, width, Gates(f, k) | |
| 3.2 | ArithmeticTensorProductFormulaPartVI §1.2 | yes (its open head 29c6cc1) | yes: frames, fabrics, goodness, send maps | |
| 3.2 | ArithmeticTensorProductFormulaPartVI §1.3 | yes (its open head 29c6cc1) | yes: load, W, potential; (i) Σ load = 2W, (ii) W ≤ potential | |
| 3.3 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (its open head a9f7484) | yes: scales: free values with 1 ≤ k ≤ M, derived powers of two, q divides H | |
| 3.3 | ArithmeticTensorProductFormulaPartIV §6.1 | yes (its open head a9f7484) | yes: pages, exteriors, scratches, fetch, taggable workers | |
| 3.4 | ArithmeticTensorProductFormulaPartIV §2.1 | yes (its open head a9f7484) | yes: closeness ≈_z; (i) monotone in z, (ii) sums, (iii) shifts, (v) transitivity below both, (vi) far terms | |
| 3.4 | ArithmeticTensorProductFormulaPartIV §3.1 | yes (its open head a9f7484) | yes: encodings, width, Gates(f, k) | |
| 3.4 | ArithmeticTensorProductFormulaPartVI §1.2 | yes (its open head 29c6cc1) | yes: frames, fabrics, goodness, send maps | |
| 3.4 | ArithmeticTensorProductFormulaPartVI §1.3 | yes (its open head 29c6cc1) | yes: load, W, potential; (i) Σ load = 2W, (ii) W ≤ potential | |
| 3.5 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (its open head a9f7484) | yes: scales: free values with 1 ≤ k ≤ M, derived powers of two, q divides H | |
| 3.5 | ArithmeticTensorProductFormulaPartIV §2.1 | yes (its open head a9f7484) | yes: closeness ≈_z; (i) monotone in z, (ii) sums, (iii) shifts, (v) transitivity below both, (vi) far terms | |
| 3.5 | ArithmeticTensorProductFormulaPartIV §3.1 | yes (its open head a9f7484) | yes: encodings, width, Gates(f, k) | |
| 3.5 | ArithmeticTensorProductFormulaPartIV §6.3 | yes (its open head a9f7484) | yes: prepared networks, unlanings, coeff_g, g(υ, x) | |
| 3.5 | ArithmeticTensorProductFormulaPartVI §1.2 | yes (its open head 29c6cc1) | yes: frames, fabrics, goodness, send maps | |
| 3.5 | ArithmeticTensorProductFormulaPartVI §1.3 | yes (its open head 29c6cc1) | yes: load, W, potential; (i) Σ load = 2W, (ii) W ≤ potential | |
| 4.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes (its open head a9f7484) | yes: Bal_(L,H,m); (i) cut, (ii)–(v) transfer, products, one term, sums | |
| 4.1 | ArithmeticTensorProductFormulaPartIV §10.2 | yes (its open head a9f7484) | yes: keys (widths ≤ w, exponent in ℤ(b), counters ≤ b), forms, tickets | |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes (its open head 29c6cc1) | yes: markets (costs > 0, connected), shapes S, A, R, L, C, T | |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes (its open head 29c6cc1) | yes: layouts, plans, patterns, boxes, cells, pulls | |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.6 | yes (its open head 29c6cc1) | yes: fees, fairness with constants (A, B) | |
| 4.2 | ArithmeticTensorProductFormulaPartIV §10.1 | yes (its open head a9f7484) | yes: markets, requests, quotes with a mark allowance | |
| 4.2 | ArithmeticTensorProductFormulaPartVI §3.1 | yes (its open head 29c6cc1) | yes: markets (costs > 0, connected), shapes S, A, R, L, C, T | |
| 4.2 | ArithmeticTensorProductFormulaPartVI §3.5 | yes (its open head 29c6cc1) | yes: 𝒞-quotes; at 𝒞_ℚ the quotes against prices | |
| 4.3 | ArithmeticTensorProductFormulaPartIV §2.2 | yes (its open head a9f7484) | yes: Bal_(L,H,m); (i) cut, (ii)–(v) transfer, products, one term, sums | |
| 4.3 | ArithmeticTensorProductFormulaPartIV §10.2 | yes (its open head a9f7484) | yes: keys (widths ≤ w, exponent in ℤ(b), counters ≤ b), forms, tickets | |
| 4.3 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (its open head a9f7484) | yes: sound forms (total, balance, widths, price), Offers, the stamp class | |
| 4.3 | ArithmeticTensorProductFormulaPartVI §3.5 | yes (its open head 29c6cc1) | yes: 𝒞-quotes; at 𝒞_ℚ the quotes against prices | |
| 4.3 | ArithmeticTensorProductFormulaPartVI §3.6 | yes (its open head 29c6cc1) | yes: fees, fairness with constants (A, B) | |
| 5.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes (its open head 29c6cc1) | yes: layouts, plans, patterns, boxes, cells, pulls | |
| 5.1 | ArithmeticTensorProductFormulaPartVI §3.3 | yes (its open head 29c6cc1) | yes: valid patterns | |
| 5.1 | ArithmeticTensorProductFormulaPartVI §3.7 | yes (its open head 29c6cc1) | yes: kept widths, the best mode, piles, outcomes | |
| 5.2 | BooleanCircuitsAndBitArithmetic §4.4 | yes (its open head 9cb6560) | yes: (ii) strings of length m + 1 represent exactly |z| ≤ 2^(m+1) − 1 | |
| 6.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes (its open head a9f7484) | yes: Bal_(L,H,m); (i) cut, (ii)–(v) transfer, products, one term, sums | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §1.2 | yes (its open head 29c6cc1) | yes: frames, fabrics, goodness, send maps | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §1.3 | yes (its open head 29c6cc1) | yes: load, W, potential; (i) Σ load = 2W, (ii) W ≤ potential | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes (its open head 29c6cc1) | yes: markets (costs > 0, connected), shapes S, A, R, L, C, T | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes (its open head 29c6cc1) | yes: layouts, plans, patterns, boxes, cells, pulls | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.3 | yes (its open head 29c6cc1) | yes: valid patterns | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.5 | yes (its open head 29c6cc1) | yes: 𝒞-quotes; at 𝒞_ℚ the quotes against prices | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.6 | yes (its open head 29c6cc1) | yes: fees, fairness with constants (A, B) | |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.7 | yes (its open head 29c6cc1) | yes: kept widths, the best mode, piles, outcomes | |
| 7.1 | ArithmeticTensorProductFormulaPartVI §1.5 | yes (its open head 29c6cc1) | yes: repacking along an additive bijection; (iv) keeps goodness, W, potentials | |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.3 | yes (its open head 29c6cc1) | yes: mixers of type (n, h, k, l) | |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.5 | yes (its open head 29c6cc1) | yes: a deck of N = (n + l + 1)·2^k mixers, numbered from 1 | |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.6 | yes (its open head 29c6cc1) | yes: dispersion and centred dispersion | |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.7 | yes (its open head 29c6cc1) | yes: scores, banks; (v) a least bank gives a mixed repacking | |
| 7.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes (its open head 29c6cc1) | yes: markets (costs > 0, connected), shapes S, A, R, L, C, T | |
| 7.1 | ArithmeticTensorProductFormulaPartVI §3.4 | yes (its open head 29c6cc1) | yes: stencils, walks, moves | |
| 7.2 | ArithmeticTensorProductFormulaPartVI §1.3 | yes (its open head 29c6cc1) | yes: load, W, potential; (i) Σ load = 2W, (ii) W ≤ potential | |
| 7.2 | ArithmeticTensorProductFormulaPartVI §1.4 | yes (its open head 29c6cc1) | yes: packet errors, loss, mixed fabrics | |
| 7.2 | ArithmeticTensorProductFormulaPartVI §3.3 | yes (its open head 29c6cc1) | yes: valid patterns | |
| 7.2 | ArithmeticTensorProductFormulaPartVI §3.6 | yes (its open head 29c6cc1) | yes: fees, fairness with constants (A, B) | |
| 7.2 | ArithmeticTensorProductFormulaPartVI §3.7 | yes (its open head 29c6cc1) | yes: kept widths, the best mode, piles, outcomes | |
| 7.3 | ArithmeticTensorProductFormulaPartIV §4.2(iv) | yes (its open head a9f7484) | yes: (iv) batched lookup d ∘ a with its gate count | |
| 7.3 | ArithmeticTensorProductFormulaPartVI §1.5 | yes (its open head 29c6cc1) | yes: repacking along an additive bijection; (iv) keeps goodness, W, potentials | |
| 7.3 | ArithmeticTensorProductFormulaPartVI §2.6 | yes (its open head 29c6cc1) | yes: dispersion and centred dispersion | |
| 7.3 | ArithmeticTensorProductFormulaPartVI §2.7 | yes (its open head 29c6cc1) | yes: scores, banks; (v) a least bank gives a mixed repacking | |
| 7.3 | ArithmeticTensorProductFormulaPartVI §3.4 | yes (its open head 29c6cc1) | yes: stencils, walks, moves | |
| 7.4 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (its open head a9f7484) | yes: scales: free values with 1 ≤ k ≤ M, derived powers of two, q divides H | |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.2 | yes (its open head 29c6cc1) | yes: frames, fabrics, goodness, send maps | |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.3 | yes (its open head 29c6cc1) | yes: load, W, potential; (i) Σ load = 2W, (ii) W ≤ potential | |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.4 | yes (its open head 29c6cc1) | yes: packet errors, loss, mixed fabrics | |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.5 | yes (its open head 29c6cc1) | yes: repacking along an additive bijection; (iv) keeps goodness, W, potentials | |
| 7.4 | ArithmeticTensorProductFormulaPartVI §2.6 | yes (its open head 29c6cc1) | yes: dispersion and centred dispersion | |
| 7.4 | ArithmeticTensorProductFormulaPartVI §2.7 | yes (its open head 29c6cc1) | yes: scores, banks; (v) a least bank gives a mixed repacking | |
| 7.4 | ArithmeticTensorProductFormulaPartVI §3.4 | yes (its open head 29c6cc1) | yes: stencils, walks, moves | |
| 7.5 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (its open head a9f7484) | yes: scales: free values with 1 ≤ k ≤ M, derived powers of two, q divides H | |
| 7.5 | ArithmeticTensorProductFormulaPartVI §1.5 | yes (its open head 29c6cc1) | yes: repacking along an additive bijection; (iv) keeps goodness, W, potentials | |
| 7.5 | ArithmeticTensorProductFormulaPartVI §2.6 | yes (its open head 29c6cc1) | yes: dispersion and centred dispersion | |
| 7.5 | ArithmeticTensorProductFormulaPartVI §2.7 | yes (its open head 29c6cc1) | yes: scores, banks; (v) a least bank gives a mixed repacking | |
| 8.1 | ArithmeticTensorProductFormulaPartIV §4.2(iv) | yes (its open head a9f7484) | yes: (iv) batched lookup d ∘ a with its gate count | |
| 8.3 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (its open head a9f7484) | yes: scales: free values with 1 ≤ k ≤ M, derived powers of two, q divides H | |
| 8.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes (its open head a9f7484) | yes: closeness ≈_z; (i) monotone in z, (ii) sums, (iii) shifts, (v) transitivity below both, (vi) far terms | |
| 8.3 | ArithmeticTensorProductFormulaPartVI §3.6 | yes (its open head 29c6cc1) | yes: fees, fairness with constants (A, B) | |
| 8.4 | ArithmeticTensorProductFormulaPartIV §3.3 | yes (its open head a9f7484) | yes: cost rules (1)–(11); (11) ready encodings at 1024·width | |
| 8.4 | ArithmeticTensorProductFormulaPartIV §9.1 | yes (its open head a9f7484) | yes: processors, dictionaries, jobs, uses, rosters, tasks, the quota clause | |
| 8.5 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (its open head a9f7484) | yes: scales: free values with 1 ≤ k ≤ M, derived powers of two, q divides H | |
| 8.5 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (its open head a9f7484) | yes: sound forms (total, balance, widths, price), Offers, the stamp class | |
| 8.5 | ArithmeticTensorProductFormulaPartVI §3.8 | yes (its open head 29c6cc1) | yes: (d) sound moves with C, (e) strategies with #D_0 ≥ 6 and factors 1, 1/4, (f) the strategy class | |
| 9.1 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (its open head a9f7484) | yes: scales: free values with 1 ≤ k ≤ M, derived powers of two, q divides H | |
| 9.1 | ArithmeticTensorProductFormulaPartIV §6.3 | yes (its open head a9f7484) | yes: prepared networks, unlanings, coeff_g, g(υ, x) | |
| 9.1 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (its open head a9f7484) | yes: sound forms (total, balance, widths, price), Offers, the stamp class | |
| 9.1 | ArithmeticTensorProductFormulaPartVI §3.8 | yes (its open head 29c6cc1) | yes: (d) sound moves with C, (e) strategies with #D_0 ≥ 6 and factors 1, 1/4, (f) the strategy class | |
| 9.2 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (its open head a9f7484) | yes: scales: free values with 1 ≤ k ≤ M, derived powers of two, q divides H | |
| 9.2 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (its open head a9f7484) | yes: sound forms (total, balance, widths, price), Offers, the stamp class | |
| 9.3 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (its open head a9f7484) | yes: scales: free values with 1 ≤ k ≤ M, derived powers of two, q divides H | |
| 9.4 | ArithmeticTensorProductFormulaPartIV §1.2 | yes (its open head a9f7484) | yes: Large_k as four nested eventualities; (i) conjunction and implication | |
| 9.4 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (its open head a9f7484) | yes: sound forms (total, balance, widths, price), Offers, the stamp class | |
| 9.4 | ArithmeticTensorProductFormulaPartVI §3.8 | yes (its open head 29c6cc1) | yes: (d) sound moves with C, (e) strategies with #D_0 ≥ 6 and factors 1, 1/4, (f) the strategy class | |
| 9.4 | ArithmeticTensorPricesPartII §8.4 | yes (its open head 571f6d5) | yes: dual-test prices over K and the wire pseudometric d_p | |
| 9.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes (its open head 23a8442) | yes: flats over ℚ and (F_d) | |
| 9.5 | ArithmeticTensorProductFormulaPartIV §1.2 | yes (its open head a9f7484) | yes: Large_k as four nested eventualities; (i) conjunction and implication | |
| 9.5 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (its open head a9f7484) | yes: sound forms (total, balance, widths, price), Offers, the stamp class | |
| 9.5 | ArithmeticTensorProductFormulaPartVI §3.8 | yes (its open head 29c6cc1) | yes: (d) sound moves with C, (e) strategies with #D_0 ≥ 6 and factors 1, 1/4, (f) the strategy class | |
| 9.5 | ArithmeticTensorProductFormulaPartVI §7.1 | yes (its open head 29c6cc1) | yes: (M_𝒞), and (M) at 𝒞_ℚ; its Remark leaves the conclusion to this roadmap | |
| 9.5 | ArithmeticTensorProductFormulaPartVI §7.4 | yes (its open head 29c6cc1) | yes: (iv′) under (M) every cost has a strategy for 𝒞_ℚ | |
| 10.3 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (its open head a9f7484) | yes: scales: free values with 1 ≤ k ≤ M, derived powers of two, q divides H | |
| 10.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes (its open head a9f7484) | yes: closeness ≈_z; (i) monotone in z, (ii) sums, (iii) shifts, (v) transitivity below both, (vi) far terms | |
| 10.3 | ArithmeticTensorProductFormulaPartIV §3.3 | yes (its open head a9f7484) | yes: cost rules (1)–(11); (11) ready encodings at 1024·width | |
| 10.3 | ArithmeticTensorProductFormulaPartIV §6.3 | yes (its open head a9f7484) | yes: prepared networks, unlanings, coeff_g, g(υ, x) | |
| 10.3 | ArithmeticTensorProductFormulaPartIV §9.1 | yes (its open head a9f7484) | yes: processors, dictionaries, jobs, uses, rosters, tasks, the quota clause | |
| 10.4 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (its open head a9f7484) | yes: scales: free values with 1 ≤ k ≤ M, derived powers of two, q divides H | |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.1 | yes (its open head a9f7484) | yes: pages, exteriors, scratches, fetch, taggable workers | |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.2 | yes (its open head a9f7484) | yes: commands and plans p(w, x) | |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.3 | yes (its open head a9f7484) | yes: prepared networks, unlanings, coeff_g, g(υ, x) | |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.4 | yes (its open head a9f7484) | yes: Feedback(c) at precision 10·r·E | |
| 10.4 | ArithmeticTensorProductFormulaPartIV §9.4 | yes (its open head a9f7484) | yes: Deploy(c) at every scale; the deployment class | |
| 10.5 | ArithmeticTensorProductFormulaPartIV §9.4 | yes (its open head a9f7484) | yes: Deploy(c) at every scale; the deployment class | |
| 11.1 | ArithmeticTensorProductFormulaPartIV §1.2(i) | yes (its open head a9f7484) | yes: Large_k as four nested eventualities; (i) conjunction and implication | |
| 11.1 | ArithmeticTensorProductFormulaPartIV §8.1 | yes (its open head a9f7484) | yes: the feedback class (F); its status names 11.1 here as its proof | |
| 11.1 | ArithmeticTensorProductFormulaPartIV §9.4 | yes (its open head a9f7484) | yes: Deploy(c) at every scale; the deployment class | |
| 11.1 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (its open head a9f7484) | yes: sound forms (total, balance, widths, price), Offers, the stamp class | |
| 11.1 | ArithmeticTensorProductFormulaPartVI §3.8 | yes (its open head 29c6cc1) | yes: (d) sound moves with C, (e) strategies with #D_0 ≥ 6 and factors 1, 1/4, (f) the strategy class | |
| 11.2 | ArithmeticTensorProductFormulaPartIV §1.2(i) | yes (its open head a9f7484) | yes: Large_k as four nested eventualities; (i) conjunction and implication | |
| 11.2 | ArithmeticTensorProductFormulaPartIV §9.4 | yes (its open head a9f7484) | yes: Deploy(c) at every scale; the deployment class | |
| 11.2 | ArithmeticTensorProductFormulaPartIV §10.3 | yes (its open head a9f7484) | yes: sound forms (total, balance, widths, price), Offers, the stamp class | |
| 11.2 | ArithmeticTensorProductFormulaPartVI §6.1 | yes (its open head 29c6cc1) | yes: 𝒞-meshes: connected involutions, centre property at 3 | |
| 11.2 | ArithmeticTensorProductFormulaPartVI §7.1 | yes (its open head 29c6cc1) | yes: (M_𝒞), and (M) at 𝒞_ℚ; its Remark leaves the conclusion to this roadmap | |
| 11.2 | ArithmeticTensorProductFormulaPartVI §7.4 | yes (its open head 29c6cc1) | yes: (iv′) under (M) every cost has a strategy for 𝒞_ℚ | |

Downstream use: 11.1, the feedback class (stated as (F) in ArithmeticTensorProductFormulaPartIV §8.1; ArithmeticTensorProductFormulaPartIX §2.2(c) takes it), 7 clauses: strategy class → ArithmeticTensorProductFormulaPartVI §3.8(f); stamp class → ArithmeticTensorProductFormulaPartIV §10.3(f); deployment class → ArithmeticTensorProductFormulaPartIV §9.4; k ≥ 1 and no flat over ℚ on ℝ^(k+1) → ArithmeticTensorProductFormulaPartIII §2.1 with ArithmeticTensorPricesPartII §8.4; Large_k → ArithmeticTensorProductFormulaPartIV §1.2; Feedback → ArithmeticTensorProductFormulaPartIV §6.4; route → 9.4 and 10.4 here.

Downstream use: 11.2, the form under meshes (left to this roadmap by the Remark of ArithmeticTensorProductFormulaPartVI §7.1), 6 clauses: (M) → ArithmeticTensorProductFormulaPartVI §7.1 with the 𝒞-meshes of its §6.1 at 𝒞_ℚ; strategies for every cost → ArithmeticTensorProductFormulaPartVI §7.4(iv′); stamp class → ArithmeticTensorProductFormulaPartIV §10.3; deployment class → ArithmeticTensorProductFormulaPartIV §9.4; every k, Large_k(Feedback) → ArithmeticTensorProductFormulaPartIV §§1.2 and 6.4; route → 9.5 and 10.4 here. In Lean neither form is statable: scales, Gates, dictionaries, fabrics and dual-test prices are in neither pin, and no supplier that defines them is on main; the module docstring says so.

Downstream use: 1.4, composition (used by 9.2 and 10.4), 4 clauses: stages and drafts → 1.3; tapes → 1.1; reservation → 1.2; closeness and cost rules → ArithmeticTensorProductFormulaPartIV §§2.1 and 3.3.

Overlap check: read ArithmeticTensorProductFormulaPartVI, ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartVIII, BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalizationPartV, CommunicationComplexity, ComparisonSortingAndSelection, PortfolioTheory; nothing shared. ArithmeticTensorProductFormulaPartVI owns the geometric half and ArithmeticTensorProductFormulaPartIV the specification, both cited; the tapes and advance stages of ArithmeticTensorProductFormulaPartVIII and the tapes and jobs of NoPatchRuleByDiagonalizationPartV are other objects under the same words; the protocol trees of CommunicationComplexity are two-party; decision trees with values in any set have one owner, DecisionTreeComplexity §1.5, with `TauCeti.CompTree` as its comparison case.

- Earlier review (same head): no finding to recheck; its small correction and its format note stand unrepaired, as C01 and N01.
- Locators: the 15 sampled sections against 35 OAI26lib files at 25d68c0 (Press/Tape, Keys, Scan, Format, Block, Start, Tile, Cell, Exchange, Transfer, Digit, Protocol, Survey, File, Layer, Branch, Step, Run, Stage, Table, Iteration, Tune, Compressed, Technique, Finale, FeedbackAPI, Result, Geo/Strategy; Scale, Spec, Proof, Stamp, Induction, Euc/Mesh, Euc/MeshProof, Deploy/Result, Deploy/Scan, Deploy/Code, TensorPrice/Basic, T/Exact/Laws); the 14 Layer 12 locators in ATG (pp. 35–72) and OAI26 (pp. 63, 68–69), all correct.
- Library at the pins: `TauCeti.DecisionTree` (Combinatorics/DecisionTree/Basic.lean), `TauCeti.CompTree` with `eval`, `cost`, `bind`, `eval_bind`, `cost_bind` (Combinatorics/ComparisonTree/Basic.lean; left subtree when x i < x j, as the README says); nine Mathlib names of the README checked with `#check`.
- Cross-roadmap citations: 136 *Needs* citations resolved and read (table above); the prose citations of ArithmeticTensorProductFormulaPartIX §§2.1(a) and 2.2(c) read in its design on the board; the three end-goal roadmaps exist (ZerosOfEllipticLFunctions and RankAndOrderOfVanishing as open pull requests, TateShafarevichFiniteness on main).
- Automatic checks, rerun: every check passed; the dependency check prints `depcheck: 89 roadmaps, 368 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s) against b475b9e13469`; the pull request changes nothing outside this folder and the supplier addition.
- Elaboration: `Suggested.lean` elaborates with no output; DecisionTreeComplexity's `Suggested.lean` with 21 `sorry` warnings and nothing else; its four new theorems were proved on a copy, and `rfl`, `simp` and `omega` close none of them.
- Filed text: 12 sections compared (board issue 40869); departures: none. The mesh of filed §11(ii) is carried as corrected after finding F01 of the first red-team round, which I read; statuses, citations and the end goal are as filed.
- Beyond the filed text: 1.1(ii), 9.3 and 10.5 as statements of their own, 4.3 and 6.1 for every capacity (the filed cap a case), the Checks, and the comparison with comparison trees; each reviewed above.

Source independence: 47 passages compared with 3 sources (statements and comments of 35 library files; ATG Lemmas 9.2, 10.1, 11.1, Sections 9.1, 10.1, 10.6, 10.7, 15.3, 15.4 and display (15.2); OAI26 Theorem 13.1 and Lemma 13.3), none shared beyond formulas and one route sentence that follows a comment's order (N02; longest shared run two words); largest share OAI26lib, 42 of 44 Locators lines; contents compared with the files of the Press folder: independent, the layer order being forced by the *Needs* (2 on 1.2; 3 on 1.1, 1.3, 2.4; 4 on 3.2; 5 on 4.1; 6 on 5.1, 5.3; 7 on 4.1, 6.1; 8 on 7.1–7.5; 9 on 8.5; 10 on 9.1; 11 on 9.4, 10.4).

Research link: Layers 9–11 prove the feedback class (F) of the induction on the dimension in OpenAI's arithmetic tensor geometry programme, the counterpart of ATG Lemma 10.1 (p. 39) and OAI26 Theorem 13.1 (p. 63); ArithmeticTensorProductFormulaPartIX uses it for flats over ℚ in every dimension toward the family's end goals (README Summary; ATG pp. 37–39).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): OAI26lib (openai/math, unrefereed) carries 1.4, 8.5, 10.4 and 11.1 as declarations and 9.3, 9.5, 10.5 and 11.2 as steps of those proofs with the strategy as data; field: mathematics; sources' author OpenAI, no match with CBirkbeck; serves the family's induction on the dimension.

## Not verifiable

- ArithmeticTensorProductFormulaPartV has only a filed target and design reviews on the board, no design text; the prose ids §§1.3(vi), 2.3(e), 6.1 and 6.4(e) in 11.2, 11.3 and the scope list were matched against the numbering its design reviews use.
- The OpenAI library was read as text at commit 25d68c0 and not built; "proved in the library" rests on the declarations having closed terms in the files read.

## Source issues

- none

## For the human reviewers

- none
