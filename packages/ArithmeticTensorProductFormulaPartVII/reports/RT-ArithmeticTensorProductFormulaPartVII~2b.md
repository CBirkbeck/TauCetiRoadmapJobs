<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43220#issuecomment-7977419949 -->
Red team round 2 pass b (claude) of bda06a8

Verdict: accepted

**Source independence:** 13 passages compared with 3 sources (the docstrings of Stage, Keys, Tune, Protocol, Auction, Compressed, Step and Check in OAI26lib beside the Conventions, 1.2, 1.3, 2.4, 6.1, 7.2, 8.5, 9.1 and 9.2; ATG Lemma 10.1, Section 9.1, Section 10.1 and display (15.2) beside 12.1 and 12.2; OAI26 Lemma 13.3 beside 12.1), none shared beyond formulas and runs of under six words; largest share OAI26lib, 42 of 44 Locators lines; contents compared with OAI26lib: a folder of modules with no table of contents, which the layers group by subject in the order their needs lines force (1 → 2 → 3 → 4–8 → 9 → 10 → 11); with ATG Sections 9–15: no mapping; independent.

**Research link:** the feedback class is this family's counterpart of the compression lemma of OpenAI, *Arithmetic tensor geometry* (2026), Lemma 10.1, and one of the four classes of that collection's induction on the dimension giving flats over ℚ, which its formal proofs on elliptic L-functions and Tate–Shafarevich groups use; README Summary and Layer 12, ATG Lemma 10.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for 1.4, 8.5, 10.4 and 11.1, declarations of the OpenAI library opened here; 9.3, 10.5, 9.5 and 11.2 are steps of those proofs restated. Field: mathematics. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: rests on DecisionTreeComplexity (main).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and three format notes, none blocking. Both findings of the first round are repaired at this head, and the repairs introduce no error. The second full pass found no false statement: every by-hand inequality, every Check and every supplier citation was recomputed or opened again, and the statements were compared once more with the library's declarations (40 files opened at the commit the README names). The values are in the tables below.

## The first round's findings at this head

- **Pass a, its one finding (the status of the flats of ArithmeticTensorProductFormulaPartIX in 11.3): repaired.** 11.3 now reads "ArithmeticTensorProductFormulaPartIX §2.2(c) states that every ℝ^n carries a flat over ℚ (proved in the collection's Lean development, the class API of Spec.lean with its term api in Proof.lean; T2 there)" (line 876). The witness holds: the library's Flats/Spec.lean has the class `API` with the field `exists_price (k : ℕ) : ∃ p : Price ℚ (EuclideanSpace ℝ (Fin k)), p.d = dist`, and Flats/Proof.lean has `theorem api : API`; the design of ArithmeticTensorProductFormulaPartIX gives (c) the status "T2 given …" in its 2.2. The two files are in the References entry and in the manifest's locator.
- **Pass b, its one finding (the bare citation `ArithmeticTensorProductFormulaPartV 6.1` on the needs line of 11.2 and in the Layer 11 Dependencies): repaired.** The needs line of 11.2 reads "§§9.5 and 10.4; ArithmeticTensorProductFormulaPartIV §1.2(i); ArithmeticTensorProductFormulaPartIV §9.4; ArithmeticTensorProductFormulaPartVI §6.1; ArithmeticTensorProductFormulaPartVI §7.1; ArithmeticTensorProductFormulaPartVI §7.4" (line 868), and the Dependencies sentence the same (line 900). No needs line and no Dependencies paragraph names Part V or Part IX (searched: the remaining mentions are in the Summary, the Conventions, the statement of 11.2, 11.3, the consumers and the scope). The statement of 11.2 now takes the mesh from ArithmeticTensorProductFormulaPartVI §6.1 at 𝒞 = 𝒞_ℚ, which I opened: a 𝒞-mesh on a nonempty finite set, connected involutions, the centre property at 3; and (M) is (M_𝒞) at 𝒞_ℚ in its 7.1. The new sentence "With its points numbered from 1 on, such a mesh is a mesh in the sense of ArithmeticTensorProductFormulaPartV" agrees with the design of that part as I could open it (its 6.1: d involutions of {1, …, N}, the same connectedness and the same bound 3). The contracts no longer have a heading for Part V, and the Summary gives the meshes of (M) to Part VI.
- **The bank bound in the route of 7.4 (both passes): repaired.** Line 541 bounds a score by 3·p^5·p^4004 < p^4010 and a bank by 2^(h + lo) scores, at most H·p^2010 ≤ H². Recomputed: (2·#D + 1)·(k + 1)·2^k·(2^k·loadCap)² ≤ 3p·p·p·(p·p^2002)² = 3·p^4009; 2^(h + lo) ≤ 2^(dH − 2000·dp) = H/p^2000; p^2010 ≤ H because 2010·M·S ≤ 10·S². The bound of one score is the library's `score_bound` (Press/Score.lean), whose first factor is the number of roles, 2·#D + 1.
- **The numbering of Parts V and IX (both passes): repaired.** The Conventions say that the two parts are never needs and are named in prose with the content of each cited statement beside its number (line 19); 11.3 names ArithmeticTensorProductFormulaPartIX §2.1(a) as the induction step and its 2.2, Remark (i). Both agree with the design of Part IX (2.1(a): given the four classes, (F_k) implies (F_(k+1)) for k ≥ 2; Remark (i) of 2.2: after (c) the hypotheses of (F) and (S) are false).
- **The needs line of 11.3 (pass a): applied differently, and the answer holds.** Part V cannot stand on a needs line (the section check answers that no roadmap has that name), and the Conventions now say so.
- **The needs lines of 2.1 and 2.2 (pass b): applied differently, and the answer holds.** With `DecisionTreeComplexity §1.5` on the two lines of a scratch copy, the section check prints two UNRESOLVED lines, the unit not being in the supplier on main yet; with the wording at this head it prints none (N03 below, for the port).
- **The free capacity in 4.1 and 4.3, the list of Part VI sections in the scope, the manifest's wording, the full names in the module docstring: applied.** 4.3(i) reads "for every set of socket names J and every capacity, in particular cap", as the library's `seller` is stated (Press/Offer.lean: for every `J` and `cap`). The unused import of `Suggested.lean` stays, with its reason in the docstring; no remark.

## C01 — The letters lo and hi stand for two constants of the scale and also for the two counters of a ticket

A reader who takes the Conventions at their word reads the fee of a ticket in 4.1 ("lo + hi as counter", line 343) as the constant dH − 2000·dp, since the Conventions define hi = 20·dp and lo = dH − hi − bl (line 25). What is meant is the sum of the two counters lo, hi ≤ b of the key (ArithmeticTensorProductFormulaPartIV §10.2: "counters lo, hi"; the library's `Auction.lo` and `Auction.hi` sum `(z b).lo` and `(z b).hi`). The counters recur in 4.1 ("the counters lo and hi of the tickets"), 6.1 ("Σ lo ≤ budget and Σ hi ≤ budget") and 8.1 ("the sums over its lanes of lo, of hi"), while 3.1, 7.1, 7.4 and 7.5 use the constants (N₀ = (n + lo + 1)·2^k, 2^(hi + lo) = H/p^2000). The Conventions settle the same clash for L and H ("Rates and the tax") but not for these two. No statement is wrong once the reading is fixed. A sentence in that convention would do: "the counters of a ticket are written lo and hi as in ArithmeticTensorProductFormulaPartIV §10.2; in Layers 3 and 7 lo and hi are the constants above", or the counters could carry a mark (lo_z, hi_z) at their first use in 4.1. The letters k (the dimension of the scale in 1.4 and Layers 9–11, a pack size in 4.1–8.5) and h (p^10000 in 3.1, the remaining high bits in 7.1) are reused in the same way, each clear from its section.

## C02 — The route of 10.4 takes a placement at fl(n) without the count that gives it

10.4 has the status "T1 given 10.2 and 10.3", and the Conventions promise that the inequalities between the numbers of a scale are written out in the routes; the route says only "a placement at fl(n) exists" (line 817), and no section states when a placement exists (3.4 defines the cells of a stock, 10.1 the placement of an offset file). The step is true. A placement of the bases at start fl(n) needs fl(n) + strip ≤ n_sc and #B ≤ n_pg·strip (the library's `placement`, Press/Table.lean, used by `place` in Press/Stock.lean). With n + 2 ≤ p: fl(n) + strip = (n + 1)·T²/p^13 ≤ T²/p^12 ≤ T²/r^2000 = n_sc; and #B ≤ progress·(E·s^400/H) ≤ p·s^400·E/H ≤ 2k·p^7·E/H = n_pg·strip, since n_pg·strip = 2k·(P/q/T)·T²/p^13 with q = H/p^20, and s^400 ≤ p. One sentence with these two inequalities, "by hand", completes the route.

## N01 — The needs line of 2.4 lists §§1.2 and 2.3 while its hypothesis "read in probe queries" is the notion of 2.1 (reached through 2.3), and 12.1 has no needs line (the Dependencies say that it needs nothing beyond the manuscripts).

## N02 — 7.1 numbers the deck μ_0, …, μ_(N₀−1) and 7.5 takes the port widths from the pack of μ_0; ArithmeticTensorProductFormulaPartVI §2.5 numbers the same deck μ_1, …, μ_N. A word in 7.1 ("numbered from 0 here") would keep the two texts in step.

## N03 — When the unit stands in the supplier, the needs lines of 2.1 and 2.2 can cite it as `DecisionTreeComplexity §1.5`, as the Dependencies of Layer 2 and the contracts already do; until then the section check refuses that form (two UNRESOLVED lines on a scratch copy).

## Declarations and their context

`Suggested.lean` declares nothing: one `module` line, one import, the module docstring and an empty namespace `TauCetiRoadmap.ArithmeticTensorProductFormulaPartVII`. There is no `variable`, no instance context, no `sorry`, no `set_option`. The declarations of the package are those of the added unit, which stand after the closing `end` of the supplier's file under fully qualified names, so no section variable of that file reaches them.

| declaration | kind, binders | README statement (DecisionTreeComplexity §1.5) | computed on an instance |
| --- | --- | --- | --- |
| `ValuedDecisionTree` | inductive, `(V α : Type*)` | leaf with a value, node with a variable and subtrees t₀ (false), t₁ (true) | — |
| `ValuedDecisionTree.eval` | def, `{V α}` | label of the leaf of x | node v (leaf a) (leaf b) at x v = true: b |
| `ValuedDecisionTree.cost` | def, `{V α}` | nodes on the path, leaf not counted | leaf: 0; node v (leaf a) (leaf b): 1 |
| `ValuedDecisionTree.bind` | def, `{V α β}` | each leaf a replaced by k a | (leaf a).bind k = k a |
| `ValuedDecisionTree.step` | def, `{V α} (x)` | a node moves to its subtree at the answer, a leaf stays | step x (leaf a) = leaf a |
| `ValuedDecisionTree.subtreesBelow` | def, `{V α}` | one entry per position at depth below n | n = 0: empty; a leaf at n = 1: one entry; two levels at n = 2: 1 + 1 + 1 = 3 |
| `eval_bind` | theorem | value of k (T.eval x) at x | T = leaf a: both sides (k a).eval x |
| `cost_bind` | theorem | T.cost x + (k (T.eval x)).cost x | T = leaf a: 0 + (k a).cost x; with a leaf counted as 1 the law fails at a leaf |
| `length_subtreesBelow_lt` | theorem, `(n) (T)` | fewer than 2^n positions | 0 < 1; 1 < 2; 3 < 4; full tree: 2^n − 1 |
| `step_iterate_of_cost_le` | theorem, `{t} (ht : T.cost x ≤ t)` | the t-th iterate is the leaf of x | leaf, t = 0: the leaf; node, t = 1 = cost: its child leaf |

The four theorems are true as typed and at the unit's generality (any `V`, `α`, `β`). The second half of (c), the iteration through a set Q, is prose in the unit and has no declaration; it follows from `step_iterate_of_cost_le` and the hypothesis on σ, by induction on the number of steps.

## Adversarial pass

Scale facts used, from ArithmeticTensorProductFormulaPartIV §1.1 and the opening of its Layer 6: g = 10^18, 1 ≤ k ≤ M, M ≥ g, R0 ≥ g·M, R ≥ g·R0, dS ≥ g·R, S = 2^dS, dp = M·S, dH = 10·S², dT = S⁴, r = 2^R, s = 2^S, p = 2^dp, H = 2^dH, T = 2^dT, h = p^10000, E = T·P, q = H/p^20, n_pg = 2k·(P/q/T), n_sc = T²/r^2000.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: hi + lo + bl = dH, lo + bl = log₂ q | definitions | lo = dH − 2020·dp ≥ 0 as 10·S² ≥ 2020·M·S; log₂ q = dH − 20·dp = lo + bl; library: `hi := 20·dp`, `block := 2000·dp`, `lo := dH − hi − block` | holds | none |
| Conventions: smaller family, weaker soundness | 𝒞′ ⊆ 𝒞_ℚ | fewer members: more quotes; a fair fee must meet every quote: fewer fair fees; soundness quantifies over fair fees: weaker. Agrees with the three API lines of ArithmeticTensorProductFormulaPartVI §§3.5, 3.6, 3.8 | holds | none |
| 1.1(i), (ii) | I = ∅; one bit used twice for {0,1}² | fee 0: 2^vol scratches read the element; repeated bit: 01 read by 0 scratches against 2^(vol − 2); (ii): triples (page, depth < d, bit < q), n_pg·d·q of them | holds | none |
| 1.2(i)–(iii) | [l, l); l > h; A = ∅ | [l, l): reserved iff every dictionary has 𝒫; l > h: never, `Reserved` begins with `l ≤ h`; `Nat.clog_zero_right` at the pin | holds | none |
| 1.3, identity draft; 1.3(i) | λ = 0; n = 0 | width 0 ≤ 0; no test; empty tape; need reserved in [σ, σ); clause 6: budget 0·charge − 1 = 0 and the map has input pins and constants only (rule 3 of the cost rules); audit = empty product 1; qual(n) = 32rE − n ≤ 64rE; Run(s, s; 0) false | holds | none |
| 1.4 | l = 0; n + l = p | (n·charge − 1) + (l·charge − 1) + 1 = (n + l)·charge − 1 for n, l ≥ 1; l = 0 gives n·charge; width ≤ p·(E/H)·p^(10⁹) ≤ E as (10⁹ + 1)·M·S ≤ 10·S²; fee ≤ n_pg·fl(n)·q = 2k·n·E/p^13 ≤ E; qual(n) + 2E ≤ aim; qual(n + l) < qual(n) as n + l ≤ p < 32rE | holds; l > 0 needed | none |
| 2.1(i), Check | parity of two bits | a tree of time ≤ 1 everywhere is a leaf or a node with two leaves (a node child costs 2 on the inboxes of its branch) | holds | none |
| 2.2(i), (ii) | n = 0, 1, 2; Q = {T} | 0 < 1, 1 < 2, 3 < 4 (library `card_hull`); a child of T is not T, so no inbox stays in {T} | holds | none |
| 2.3 | parity in 𝔽₂; ℓ = 0 | pool ≤ #C + #I·#C·2^ℓ; bits 1, 0, 1: sum 0, finish 1 − 2·0 = 1; ℓ = 0: every lap tree is a leaf on the inbox | holds | none |
| 2.4(i) | sums ≥ rad; arity m = 1 | min(min(a, rad) + v, rad) = min(a + v, rad); a sum ≥ rad equals no report; (q/p^300)·p^256 ≤ q ≤ 8·m·q; log₂ of the pool ≤ 1 + dH + p^256 + (p^32 + 1)(8·dH + 1) ≤ p^4096; p^400 + 8·p^33 ≤ p^500 | holds | none |
| 3.2(i), Check | self-looped position, width 1 | [y_out = y_in]: 1 + 1 = 2 = 2^W; (−1)^(y_out): 1 − 1 = 0 | holds, sharp | none |
| 3.4(i), Check | limit 0; exponents −aim, aim − 1 | a ≥ 1 in a weight, so W ≤ potential ≤ 0; 2^(−aim) ≤ 2^(−aim); 2^(aim − 1) is at distance ≥ 2^(aim − 1) > 2^(−aim) from every multiple of 2^aim | holds, sharp | none |
| 3.5; 9.2 First | limit base(cycles) | target·s ≥ (E/r^4000 − 1)·s ≥ 2E − s ≥ E as s ≥ 2·r^4000 and s ≤ E; so target·s^501 ≥ E·s^500; H/q = 2^(20·dp) = 2^hi; library `start`: a, b ≤ M, `big c ≤ limit`, `big = E·s^500` | holds | none |
| 4.1 Check | the empty tile | mass 0, value 1; one supply assignment at widths 0; cash 2^0·1 = 1 at one ticket, 0 at the others; by the criterion of balance certificates (their (vii)): F_(0,0) = 1 ≤ 2^0 and 1 ∈ ℤ; fee: 0 ≤ N·0 and 0 ≤ x + ε·0 + N·0 + tax | holds | none |
| 4.2, 4.3 | direction of the comparison | the tile's quote bounds every price within all costs; the stamp quote asks the bound of prices within the positive costs and y on marked wires, with right side x + 0·y; all costs of a shape's market are positive | every quote of the tile is a quote of the request, as (price) needs | none |
| 5.2(i), (ii) | m = 0, 1, 2 | m = 0: with a position both sides 0, with none both 1; m = 1: −1, 0, 1 and not 2; m = 2: 1 = 1 + 2·0 = −1 + 2·1; library `digits_exist`: absolute value below 2^n | holds | none |
| 5.3 | a cell's sign | ≤ 2^(Σ mass)·2^(bundle width) ≤ 2^(2·pile) < 2^m when 2·pile < m | holds | none |
| 6.1(i), (ii) | W = 0; W = 1, N = 0, L = 1, ζ = 0 | risk(N, 0) = 0; risk(0, 1) = 3; masses (N + 1)·Σ loads = (N + 1)·2W plus ⌈log₂ 2^W⌉ = W; hypotheses: budget ≥ 2 and H·(budget + 1) ≥ 3 | holds | none |
| 7.4(i) | rad | port total ≤ H·p^2002 ≤ H²; score ≤ 3·p^4009; bank ≤ (H/p^2000)·p^4010 = H·p^2010 ≤ H² < H⁸ | holds | none |
| 7.5 | laps, queries, statistics | 2^(h + lo) ≤ 2^(lo + 20·dp) ≤ 2^(lo + 1700·dp) = q/p^300; N₀·2^k ≤ (dH + 1)·M² ≤ p³ and p³·p^128 ≤ p^256; 2·#D + N₀ ≤ p^32 | holds | none |
| 8.3 | masses and piles | mass ≤ 2^k·loadCap ≤ τ·p^2002; N·mass, tax·mass ≤ p^2004 ≤ p^2040; box pile ≤ (2N + 1)·mass ≤ 3τ²·loadCap (the library proves 4τ²·loadCap); cell pile ≤ 3τ³·loadCap ≤ next loadCap ≤ p^2002; 2·p^2002 < p^2040; goal − (aim + limit) = aim | holds | none |
| 8.5(i), Checks | x = E/r^4000; r = 128, 129 | E ≤ 2·r^4000·x; goal ≤ (256·r^4001 + 1)·x ≤ r^4002·x; risk(N, x) = (2N + 3)·x; L·(budget + 1) > r^9991·x; H·(budget + 1) > r^29991·x; 129² = 16641 ≥ 16513 and 128² = 16384 < 16385; additive terms ≤ 2M·x/r⁹ + E·s^400·p³/p^2000 ≤ x/r⁶ | holds; hypotheses are those of the library's `step` | none |
| 9.1, 9.2 | last = 0; i < last; i = last | steps = cycles at last = 0; 100·τ·steps ≤ 50100·τ²·S ≤ M·S; (l + 1)·k₀ ≤ 501·S·τ² ≤ 20·M·S; i < last: bar/r⁶ ≤ 2x/r⁶ ≤ x/r³; last: x/4 + last·x/(4r³) + bar/r⁶ ≤ x/2 = base(j); last = 0: x/4 + x/r⁶ ≤ x/2 | holds | none |
| 9.3, 9.4, 9.5 | k = 0; order of the choices | n = 1 + 3·steps ≤ 1 + 1503·S·M ≤ p − 2; the strategy class is asked at n = k + 1 > 0; rates before the strategy, taxes after R, dS after the taxes (library `armed`) | holds for every k | none |
| 10.3, Checks | quota; precision | n·rent + (T² − T²/r^1000) + T²/r^1500 ≤ T² − T²/r^1100 iff n·rent + T²/r^1500 + T²/r^1100 ≤ T²/r^1000; n·rent ≤ T²/p⁴; qual(n) ≥ 31rE ≥ 10rE | holds | none |
| 10.4, 10.5 | slots; the placement | indexing at n < p; composition with l = 1 and n + 1 ≤ p; tasks at n + 1 < p; placement: (n + 1)·T²/p^13 ≤ T²/r^2000 and p·s^400·E/H ≤ 2k·p^7·E/H | holds; the placement count is not in the route | C02 |
| 11.1, 11.2 | k = 0; (M) at the translation meshes | no scale has dimension 0, so Large_0 holds of everything; library: `feedback k _ fail`, the bound 1 ≤ k unused; translations of 𝔽₂^e have max(2, d)^r > M for r ≥ 2, so they do not give (M) | holds | none |
| 11.3 | the logic of the remark | if 𝒞 ⊇ 𝒞_ℚ excluded the n-cube, so would 𝒞_ℚ, and ℝ^n would have no flat; library: the mesh class asks ¬Flat k; a flat occurs in Press outside Geo in FeedbackAPI, Technique, Tune and Iteration only (searched) | holds given the cited statements | none |
| 12.1, 12.2 | the manuscripts at their locators | Lemma 10.1: a modular k-flat and no (k + 1)-flat, X₀ = C_S·S, X* = 2^(−N)·X₀, 1 ≤ N ≤ a·log h, h ≤ z ≤ c_z·X* (ATG line 1930–1933); V = 2^h, T = 2^((log h)^4), H = h^K, P = V/h^A (ATG line 1754); (15.2) (ATG line 3609); Lemma 10.1 applied at ATG lines 2638 and 3597 | holds | none |

## Supplier citations

Every section is new, so every cross-roadmap item of a needs line has a row. The suppliers were read at the heads the section check names below; DecisionTreeComplexity on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.1 | yes, at its open head | yes | pages (n_pg = 2k·(P/q/T), Layer 6 opening), exteriors, scratches (n_sc = T²/r^2000) |
| 1.2 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, at its open head | yes | processors (8·m·q steps), dictionaries, jobs and uses, tasks with the quota clause |
| 1.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes, at its open head | yes | closeness; (i) monotone, (ii) sums at ⌈log₂ #I⌉, (iii) shifts, (v) transitivity below both, (vi) far terms |
| 1.3 | ArithmeticTensorProductFormulaPartIV §3.1 | yes, at its open head | yes | encodings, width, Gates(f, k) |
| 1.3 | ArithmeticTensorProductFormulaPartIV §3.3 | yes, at its open head | yes | rules (1)–(4) and readiness (11) at 1024·width |
| 1.3 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, at its open head | yes | processors (8·m·q steps), dictionaries, jobs and uses, tasks with the quota clause |
| 1.4 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, at its open head | yes | the tower: k ≤ M, dp = M·S, dH = 10·S², q = H/p^20, E = T·P, all powers of two |
| 1.4 | ArithmeticTensorProductFormulaPartIV §2.1 | yes, at its open head | yes | closeness; (i) monotone, (ii) sums at ⌈log₂ #I⌉, (iii) shifts, (v) transitivity below both, (vi) far terms |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.3 | yes, at its open head | yes | rules (1)–(4) and readiness (11) at 1024·width |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.1 | yes, at its open head | yes | pages (n_pg = 2k·(P/q/T), Layer 6 opening), exteriors, scratches (n_sc = T²/r^2000) |
| 2.1 | DecisionTreeComplexity Layer 1 (its section on decision trees with values in any set) | Layer 1 is on main and ends at 1.4; the section is the unit this package adds as §1.5 | yes, in the unit | (a) grafting |
| 2.1 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, at its open head | yes | processors (8·m·q steps), dictionaries, jobs and uses, tasks with the quota clause |
| 2.2 | DecisionTreeComplexity Layer 1 (its section on decision trees with values in any set) | Layer 1 is on main and ends at 1.4; the section is the unit this package adds as §1.5 | yes, in the unit | (b) count of subtrees, (c) the run through a pool |
| 2.2 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, at its open head | yes | processors (8·m·q steps), dictionaries, jobs and uses, tasks with the quota clause |
| 2.4 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, at its open head | yes | processors (8·m·q steps), dictionaries, jobs and uses, tasks with the quota clause |
| 3.1 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, at its open head | yes | the tower: k ≤ M, dp = M·S, dH = 10·S², q = H/p^20, E = T·P, all powers of two |
| 3.1 | ArithmeticTensorProductFormulaPartIV §3.1 | yes, at its open head | yes | encodings, width, Gates(f, k) |
| 3.2 | ArithmeticTensorProductFormulaPartVI §1.2 | yes, at its open head | yes | frames, good frames, fabrics, ports |
| 3.2 | ArithmeticTensorProductFormulaPartVI §1.3 | yes, at its open head | yes | load, W, potential with a ≥ 1; (i) Σ load = 2W, (ii) W ≤ potential |
| 3.3 | ArithmeticTensorProductFormulaPartIV §6.1 | yes, at its open head | yes | pages (n_pg = 2k·(P/q/T), Layer 6 opening), exteriors, scratches (n_sc = T²/r^2000) |
| 3.4 | ArithmeticTensorProductFormulaPartIV §2.1 | yes, at its open head | yes | closeness; (i) monotone, (ii) sums at ⌈log₂ #I⌉, (iii) shifts, (v) transitivity below both, (vi) far terms |
| 3.4 | ArithmeticTensorProductFormulaPartIV §3.1 | yes, at its open head | yes | encodings, width, Gates(f, k) |
| 3.4 | ArithmeticTensorProductFormulaPartVI §1.2 | yes, at its open head | yes | frames, good frames, fabrics, ports |
| 3.4 | ArithmeticTensorProductFormulaPartVI §1.3 | yes, at its open head | yes | load, W, potential with a ≥ 1; (i) Σ load = 2W, (ii) W ≤ potential |
| 3.5 | ArithmeticTensorProductFormulaPartIV §2.1 | yes, at its open head | yes | closeness; (i) monotone, (ii) sums at ⌈log₂ #I⌉, (iii) shifts, (v) transitivity below both, (vi) far terms |
| 3.5 | ArithmeticTensorProductFormulaPartIV §3.1 | yes, at its open head | yes | encodings, width, Gates(f, k) |
| 3.5 | ArithmeticTensorProductFormulaPartIV §6.3 | yes, at its open head | yes | prepared networks (six directions, e_net = E·s^400), unlanings, coeff_g |
| 3.5 | ArithmeticTensorProductFormulaPartVI §1.2 | yes, at its open head | yes | frames, good frames, fabrics, ports |
| 3.5 | ArithmeticTensorProductFormulaPartVI §1.3 | yes, at its open head | yes | load, W, potential with a ≥ 1; (i) Σ load = 2W, (ii) W ≤ potential |
| 4.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes, at its open head | yes | Bal; (i) cut, (ii) transfer, (iii) products, (iv) one term, (v) sums |
| 4.1 | ArithmeticTensorProductFormulaPartIV §10.2 | yes, at its open head | yes | keys with bounds w, b and counters lo, hi; tickets |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes, at its open head | yes | markets with costs > 0, shapes R, L, C, T |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes, at its open head | yes | layouts, traces, routes, plans, patterns, boxes, cells, nodes |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.6 | yes, at its open head | yes | fees and fairness with constants (A, B) |
| 4.2 | ArithmeticTensorProductFormulaPartIV §10.1 | yes, at its open head | yes | markets, requests, quotes with mark allowance |
| 4.2 | ArithmeticTensorProductFormulaPartVI §3.1 | yes, at its open head | yes | markets with costs > 0, shapes R, L, C, T |
| 4.2 | ArithmeticTensorProductFormulaPartVI §3.5 | yes, at its open head | yes | 𝒞-quotes, the case 𝒞_ℚ written out |
| 4.3 | ArithmeticTensorProductFormulaPartIV §2.2 | yes, at its open head | yes | Bal; (i) cut, (ii) transfer, (iii) products, (iv) one term, (v) sums |
| 4.3 | ArithmeticTensorProductFormulaPartIV §10.2 | yes, at its open head | yes | keys with bounds w, b and counters lo, hi; tickets |
| 4.3 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, at its open head | yes | sound forms, Offers (w ≥ N·mass, b ≥ B·mass), the stamp class (N before D, L, H; B after) |
| 4.3 | ArithmeticTensorProductFormulaPartVI §3.5 | yes, at its open head | yes | 𝒞-quotes, the case 𝒞_ℚ written out |
| 4.3 | ArithmeticTensorProductFormulaPartVI §3.6 | yes, at its open head | yes | fees and fairness with constants (A, B) |
| 5.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes, at its open head | yes | layouts, traces, routes, plans, patterns, boxes, cells, nodes |
| 5.1 | ArithmeticTensorProductFormulaPartVI §3.3 | yes, at its open head | yes | valid patterns |
| 5.1 | ArithmeticTensorProductFormulaPartVI §3.7 | yes, at its open head | yes | kept widths, best mode, piles, outcomes |
| 5.2 | BooleanCircuitsAndBitArithmetic §4.4 | yes, at its open head | yes | (ii) strings of length m + 1 represent exactly z of absolute value at most 2^(m+1) − 1 |
| 6.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes, at its open head | yes | Bal; (i) cut, (ii) transfer, (iii) products, (iv) one term, (v) sums |
| 6.1 | ArithmeticTensorProductFormulaPartVI §1.2 | yes, at its open head | yes | frames, good frames, fabrics, ports |
| 6.1 | ArithmeticTensorProductFormulaPartVI §1.3 | yes, at its open head | yes | load, W, potential with a ≥ 1; (i) Σ load = 2W, (ii) W ≤ potential |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes, at its open head | yes | markets with costs > 0, shapes R, L, C, T |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes, at its open head | yes | layouts, traces, routes, plans, patterns, boxes, cells, nodes |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.3 | yes, at its open head | yes | valid patterns |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.5 | yes, at its open head | yes | 𝒞-quotes, the case 𝒞_ℚ written out |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.6 | yes, at its open head | yes | fees and fairness with constants (A, B) |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.7 | yes, at its open head | yes | kept widths, best mode, piles, outcomes |
| 7.1 | ArithmeticTensorProductFormulaPartVI §1.5 | yes, at its open head | yes | repacking; (iv) keeps goodness, W, potentials |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.3 | yes, at its open head | yes | mixers of type (n, h, k, l), existing exactly when n = h + k |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.5 | yes, at its open head | yes | the deck of N = (n + l + 1)·2^k mixers (numbered from 1 there) |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.6 | yes, at its open head | yes | dispersion |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.7 | yes, at its open head | yes | score over 2·#D + 1 roles, bank = Σ_y score, (v) least bank gives a mixed repacking |
| 7.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes, at its open head | yes | markets with costs > 0, shapes R, L, C, T |
| 7.1 | ArithmeticTensorProductFormulaPartVI §3.4 | yes, at its open head | yes | windows, stencils with walks, moves |
| 7.2 | ArithmeticTensorProductFormulaPartVI §1.3 | yes, at its open head | yes | load, W, potential with a ≥ 1; (i) Σ load = 2W, (ii) W ≤ potential |
| 7.2 | ArithmeticTensorProductFormulaPartVI §1.4 | yes, at its open head | yes | packet errors, loss, mixed fabrics |
| 7.2 | ArithmeticTensorProductFormulaPartVI §3.3 | yes, at its open head | yes | valid patterns |
| 7.2 | ArithmeticTensorProductFormulaPartVI §3.6 | yes, at its open head | yes | fees and fairness with constants (A, B) |
| 7.2 | ArithmeticTensorProductFormulaPartVI §3.7 | yes, at its open head | yes | kept widths, best mode, piles, outcomes |
| 7.3 | ArithmeticTensorProductFormulaPartIV §4.2(iv) | yes, at its open head | yes | batched lookup with its gate count |
| 7.3 | ArithmeticTensorProductFormulaPartVI §1.5 | yes, at its open head | yes | repacking; (iv) keeps goodness, W, potentials |
| 7.3 | ArithmeticTensorProductFormulaPartVI §2.6 | yes, at its open head | yes | dispersion |
| 7.3 | ArithmeticTensorProductFormulaPartVI §2.7 | yes, at its open head | yes | score over 2·#D + 1 roles, bank = Σ_y score, (v) least bank gives a mixed repacking |
| 7.3 | ArithmeticTensorProductFormulaPartVI §3.4 | yes, at its open head | yes | windows, stencils with walks, moves |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.2 | yes, at its open head | yes | frames, good frames, fabrics, ports |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.3 | yes, at its open head | yes | load, W, potential with a ≥ 1; (i) Σ load = 2W, (ii) W ≤ potential |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.4 | yes, at its open head | yes | packet errors, loss, mixed fabrics |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.5 | yes, at its open head | yes | repacking; (iv) keeps goodness, W, potentials |
| 7.4 | ArithmeticTensorProductFormulaPartVI §2.6 | yes, at its open head | yes | dispersion |
| 7.4 | ArithmeticTensorProductFormulaPartVI §2.7 | yes, at its open head | yes | score over 2·#D + 1 roles, bank = Σ_y score, (v) least bank gives a mixed repacking |
| 7.4 | ArithmeticTensorProductFormulaPartVI §3.4 | yes, at its open head | yes | windows, stencils with walks, moves |
| 7.5 | ArithmeticTensorProductFormulaPartVI §1.5 | yes, at its open head | yes | repacking; (iv) keeps goodness, W, potentials |
| 7.5 | ArithmeticTensorProductFormulaPartVI §2.6 | yes, at its open head | yes | dispersion |
| 7.5 | ArithmeticTensorProductFormulaPartVI §2.7 | yes, at its open head | yes | score over 2·#D + 1 roles, bank = Σ_y score, (v) least bank gives a mixed repacking |
| 8.1 | ArithmeticTensorProductFormulaPartIV §4.2(iv) | yes, at its open head | yes | batched lookup with its gate count |
| 8.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes, at its open head | yes | closeness; (i) monotone, (ii) sums at ⌈log₂ #I⌉, (iii) shifts, (v) transitivity below both, (vi) far terms |
| 8.3 | ArithmeticTensorProductFormulaPartVI §3.6 | yes, at its open head | yes | fees and fairness with constants (A, B) |
| 8.4 | ArithmeticTensorProductFormulaPartIV §3.3 | yes, at its open head | yes | rules (1)–(4) and readiness (11) at 1024·width |
| 8.4 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, at its open head | yes | processors (8·m·q steps), dictionaries, jobs and uses, tasks with the quota clause |
| 8.5 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, at its open head | yes | the tower: k ≤ M, dp = M·S, dH = 10·S², q = H/p^20, E = T·P, all powers of two |
| 8.5 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, at its open head | yes | sound forms, Offers (w ≥ N·mass, b ≥ B·mass), the stamp class (N before D, L, H; B after) |
| 8.5 | ArithmeticTensorProductFormulaPartVI §3.8 | yes, at its open head | yes | (d) sound moves, (e) strategies with #D_0 ≥ 6 and factors 1, 1/4, (f) the strategy class at n > 0 |
| 9.1 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, at its open head | yes | the tower: k ≤ M, dp = M·S, dH = 10·S², q = H/p^20, E = T·P, all powers of two |
| 9.1 | ArithmeticTensorProductFormulaPartIV §6.3 | yes, at its open head | yes | prepared networks (six directions, e_net = E·s^400), unlanings, coeff_g |
| 9.1 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, at its open head | yes | sound forms, Offers (w ≥ N·mass, b ≥ B·mass), the stamp class (N before D, L, H; B after) |
| 9.1 | ArithmeticTensorProductFormulaPartVI §3.8 | yes, at its open head | yes | (d) sound moves, (e) strategies with #D_0 ≥ 6 and factors 1, 1/4, (f) the strategy class at n > 0 |
| 9.2 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, at its open head | yes | the tower: k ≤ M, dp = M·S, dH = 10·S², q = H/p^20, E = T·P, all powers of two |
| 9.2 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, at its open head | yes | sound forms, Offers (w ≥ N·mass, b ≥ B·mass), the stamp class (N before D, L, H; B after) |
| 9.4 | ArithmeticTensorProductFormulaPartIV §1.2 | yes, at its open head | yes | Large_k as four nested eventualities; (i) conjunction and monotonicity |
| 9.4 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, at its open head | yes | sound forms, Offers (w ≥ N·mass, b ≥ B·mass), the stamp class (N before D, L, H; B after) |
| 9.4 | ArithmeticTensorProductFormulaPartVI §3.8 | yes, at its open head | yes | (d) sound moves, (e) strategies with #D_0 ≥ 6 and factors 1, 1/4, (f) the strategy class at n > 0 |
| 9.4 | ArithmeticTensorPricesPartII §8.4 | yes, at its open head | yes | dual-test prices and their wire pseudometric |
| 9.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes, at its open head | yes | flats over ℚ, (F_d) |
| 9.5 | ArithmeticTensorProductFormulaPartIV §1.2 | yes, at its open head | yes | Large_k as four nested eventualities; (i) conjunction and monotonicity |
| 9.5 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, at its open head | yes | sound forms, Offers (w ≥ N·mass, b ≥ B·mass), the stamp class (N before D, L, H; B after) |
| 9.5 | ArithmeticTensorProductFormulaPartVI §3.8 | yes, at its open head | yes | (d) sound moves, (e) strategies with #D_0 ≥ 6 and factors 1, 1/4, (f) the strategy class at n > 0 |
| 9.5 | ArithmeticTensorProductFormulaPartVI §7.1 | yes, at its open head | yes | (M_𝒞) and (M) at 𝒞_ℚ, max(2, d)^r points |
| 9.5 | ArithmeticTensorProductFormulaPartVI §7.4 | yes, at its open head | yes | (iv′) under (M) every cost has a strategy for 𝒞_ℚ |
| 10.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes, at its open head | yes | closeness; (i) monotone, (ii) sums at ⌈log₂ #I⌉, (iii) shifts, (v) transitivity below both, (vi) far terms |
| 10.3 | ArithmeticTensorProductFormulaPartIV §3.3 | yes, at its open head | yes | rules (1)–(4) and readiness (11) at 1024·width |
| 10.3 | ArithmeticTensorProductFormulaPartIV §6.3 | yes, at its open head | yes | prepared networks (six directions, e_net = E·s^400), unlanings, coeff_g |
| 10.3 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, at its open head | yes | processors (8·m·q steps), dictionaries, jobs and uses, tasks with the quota clause |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.1 | yes, at its open head | yes | pages (n_pg = 2k·(P/q/T), Layer 6 opening), exteriors, scratches (n_sc = T²/r^2000) |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.2 | yes, at its open head | yes | commands and plans |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.3 | yes, at its open head | yes | prepared networks (six directions, e_net = E·s^400), unlanings, coeff_g |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.4 | yes, at its open head | yes | Feedback(c) at precision 10·r·E |
| 10.4 | ArithmeticTensorProductFormulaPartIV §9.4 | yes, at its open head | yes | Deploy(c), which holds at every scale; the deployment class |
| 10.5 | ArithmeticTensorProductFormulaPartIV §9.4 | yes, at its open head | yes | Deploy(c), which holds at every scale; the deployment class |
| 11.1 | ArithmeticTensorProductFormulaPartIV §1.2(i) | yes, at its open head | yes | conjunction and monotonicity of Large_k |
| 11.1 | ArithmeticTensorProductFormulaPartIV §8.1 | yes, at its open head | yes | (F): k ≥ 1, failure of (F_(k+1)) gives Large_k(Feedback); its status names 11.1 here |
| 11.1 | ArithmeticTensorProductFormulaPartIV §9.4 | yes, at its open head | yes | Deploy(c), which holds at every scale; the deployment class |
| 11.1 | ArithmeticTensorProductFormulaPartVI §3.8 | yes, at its open head | yes | (d) sound moves, (e) strategies with #D_0 ≥ 6 and factors 1, 1/4, (f) the strategy class at n > 0 |
| 11.2 | ArithmeticTensorProductFormulaPartIV §1.2(i) | yes, at its open head | yes | conjunction and monotonicity of Large_k |
| 11.2 | ArithmeticTensorProductFormulaPartIV §9.4 | yes, at its open head | yes | Deploy(c), which holds at every scale; the deployment class |
| 11.2 | ArithmeticTensorProductFormulaPartVI §6.1 | yes, at its open head | yes | 𝒞-meshes on a nonempty finite set, centre property at 3 |
| 11.2 | ArithmeticTensorProductFormulaPartVI §7.1 | yes, at its open head | yes | (M_𝒞) and (M) at 𝒞_ℚ, max(2, d)^r points |
| 11.2 | ArithmeticTensorProductFormulaPartVI §7.4 | yes, at its open head | yes | (iv′) under (M) every cost has a strategy for 𝒞_ℚ |

Review of the addition (DecisionTreeComplexity §1.5). It belongs to that roadmap's Layer 1 (decision trees, certificates and sensitivity), whose last unit on main is `### 1.4 The chain`; the id 1.5 is free there and named nowhere in that README, and no other open pull request or board package adds a unit to that roadmap. The unit has the form of the layer's units (a `###` heading, the statement, a Route, Checks, a `*Needs:*` line citing 1.1), no source line, no record line and no gap wording. It is stated for any variables and values, not for inboxes. Neither pinned library states it: Mathlib has no decision tree, and Tau Ceti has `TauCeti.DecisionTree` (variables `Fin n`, Boolean outputs, depth, no cost) and `TauCeti.CompTree` (comparison nodes, inputs in a linear order) with `eval`, `cost`, `bind`, `eval_bind`, `cost_bind`; the unit says how each is a case, with the node convention of the pin (the left subtree when x i < x j, so t₁ = l). Its derivation is visible in its Route (inductions on the tree, on n and on t). The three Checks were recomputed: depth 3 against largest cost 2 for the tree v, v, w; 3 < 4 and 1 < 2; a leaf-counting cost breaks additivity at a leaf. The supplier's scope leaves out the size of decision trees; the count of (b) concerns the positions of one tree and defines no measure of a function, as the unit says.

## Checks run

Dependency check:

    depcheck: 86 roadmaps, 345 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
    sections: 0 finding(s) against 560ed2ad1bc3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Every supplier named on a needs line is on main (DecisionTreeComplexity) or earlier in the merge order (ArithmeticTensorPricesPartII, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartVI, BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormulaPartIV); this roadmap is the line after ArithmeticTensorProductFormulaPartIV. The head of ArithmeticTensorProductFormulaPartIV has moved since the first round; its sections cited here were read again at the new head, and its 8.1 still names 11.1 of this roadmap as the place where the feedback class is proved.

## Headline theorems and padding

Headlines, from the Summary: composition of runs and advances (1.4); one step of a strategy (8.5); the press at one scale (9.3 and 10.5); the feedback class in the library's form and under meshes (11.1 and 11.2). None is statable at the pins. Each needs a scale with its derived numbers, closeness, encodings and gate counts, pages, scratches, processors, dictionaries and jobs; 8.5 also needs fabrics, patterns, fees and sound moves, and 11.1 prepared networks, plans, largeness, the three classes and dual-test prices. Neither pinned library has any of these (searched by object: no scale, no dual-test price, no fabric; the only decision trees are the two named above), and they are far more than a few simple definitions. The module docstring names each headline with what it lacks, and nothing is stated in its place. The file declares nothing, so nothing is padding and there is no `sorry`, no sorry'd data and no `set_option`. In the added unit the two grafting laws are short inductions rather than one library lemma, and the supplier's file states its sections' named results in the same way; I raise nothing on them.

## Verified sound

- Read in full: the README (1033 lines, 45 numbered sections in 12 layers), `Suggested.lean` (0 declarations), the added unit and its 10 declarations (6 definitions with real bodies, 4 theorems), `additions.json`, `sources.toml`, the filed text, the two reports of the first round and its repair.
- Adversarial pass: 29 rows above, each with computed values. Checks tested: the 32 of the README and the 3 of the unit; none false, none vacuous, none a restatement of its definition.
- Library, at the commit the README names: 40 files opened. Compared with the README, constants included: Stage (the eleven clauses, Advance, Run), Run (`append`, `Run.trans` with 0 < l and n + l ≤ p), Tape (`fee_le`, `fiber`, `join`), Keys (`Reserved`, `dedicate`), Table (`strip`, `Placement`, `placement`), Format (`Format`, `Turn`, `next`, `toll`), Stock (`Valid`, `far`, `place`), Start (`fmt`, `big`, `start`), Tree (`Read` and its rules), Scan (`Stays`, `card_hull`, `processor`, `scan`), Check (`rad`, `Claims`, clipping, `probe`, `scan_check`), Validator (`build`: q/p^300, p^32, p^400, the input bound, n < p), File (`fill` modulo rad, `fill_eq`), Survey (`record`, `vote`, `survey_uses`), Score (`score_bound`), Tile, Sale (`quote`, `Good`), Offer (`Honest`, `seller`), Digit (`digits_exist`, `Row.digits`, `next`), Auction (`risk`, `Wins`, `total`, `balance`, `cut`), Protocol (`cap`, `goal`, `Protocol`, `summary_eq`, `mixed`, `net_eq`, `pile`, `window`, `near`), Layer (`correct`, `sound`, `layer`), Step (`step`), Tune (`size`, `complexity`, `Fits`, `Tuned`, `Armed`, `armed`), Iteration (`At`, `first`, `advance`, `cycle`, `finish`, `compressed`), Compressed, Technique (`Quote`, `Fair`, `Sound`, `Strategy`, `Technique`), Index (`window` with a strict bound, `advance`), Order (`budget`), Package (`payload`, its fee W), Finale (`weight`, `uses`, `tasks`, `feedback`), FeedbackAPI, Result, Block, Geo/Strategy (the instance from the mesh and law classes), Euc/Mesh, Euc/MeshProof, Spec, Proof, Stamp.
- Manuscript locators: 14 of 14 found at the printed pages given (ATG Sections 9.1, 9.2, 10.1, 10.6, 10.7, 15.3, 15.4, Lemmas 9.2, 10.1, 11.1 and display (15.2); OAI26 Theorem 13.1 and Lemma 13.3).
- Supplier citations: 125 rows above, every cited section opened and found to state what is used. Pinned names of the contracts: the ten Mathlib names (`Finset.prod_univ_sum`, `Fintype.sum_prod_type`, `Fintype.prod_sum_type`, `Function.extend`, `Function.Injective.extend_apply`, `Function.Embedding.nonempty_of_card_le`, `Nat.clog` with `Nat.clog_zero_right`, `Nat.card_fun`, `SignType`, `Classical.choice`) and the nine Tau Ceti names exist at the pins.
- Ownership: the feedback class is stated in ArithmeticTensorProductFormulaPartIV §8.1 and proved here; ArithmeticTensorProductFormulaPartVI leaves the conclusion under (M) to this roadmap (its scope and the Remark of its 7.1). The three end goals of the Summary are roadmaps that exist (RankAndOrderOfVanishing and ZerosOfEllipticLFunctions as open roadmaps, TateShafarevichFiniteness on main); they are named as goals, not as needs. No roadmap on main or open states query trees, decision trees with values, reserved slots or the press's objects.
- Policy: the pull request changes only the package folder (README, `Suggested.lean`, the unit and its record, the manifest, the metadata and the reports); no pull-request number, process word, machine path, `lemma`, gap wording or algorithm in the README, the Lean file or the unit.
- Filed text: 12 sections compared; departures: none

  The two places where the head differs from the filed wording of section 11 (board issue 40869) are the mesh of (ii), now the 𝒞_ℚ-mesh of ArithmeticTensorProductFormulaPartVI §6.1 with Part V named beside it, and the needs of that section without Part V; the repair's report records both as corrected after pass b's finding of the first round, and I checked them against that finding. The status of the flats of Part IX is carried as filed. The statuses of sections 1–10 (T1 and T2 clause by clause) and the nine differences of section 12 are as filed.

## Not verifiable

- The library files Deploy/Scan.lean and Deploy/Code.lean are not among the texts I could open; 11.3 names them (prefix sums; codes decoded in 2^24·(1 + bits) gates) inside an outline only.
- ArithmeticTensorProductFormulaPartV is a design on the board: I opened a revision of it one step older than the one the repair names. Its 1.3(vi), 2.3(e), 6.1 and 6.4(e) state what 11.2 and 11.3 say of them there; the later revision was not available to me.
- That the unit's declarations elaborate when appended to the supplier's file: I ran no Lean in this pass; the earlier reports record it.
- The T2 routes of 3.5, 4.3, 5.1, 7.5, 8.2, 8.3, 10.2 and 10.3 beneath the declarations compared above (Seed, Cashier, Builder, Cache, Branch, Exchange, Transfer, Cell, Meter, Evaluate and others were not read proof by proof), with the status the filed text gives them.

## Source issues

- none

Source independence: 13 passages compared with 3 sources (the docstrings of Stage, Keys, Tune, Protocol, Auction, Compressed, Step and Check in OAI26lib beside the Conventions, 1.2, 1.3, 2.4, 6.1, 7.2, 8.5, 9.1 and 9.2; ATG Lemma 10.1, Section 9.1, Section 10.1 and display (15.2) beside 12.1 and 12.2; OAI26 Lemma 13.3 beside 12.1), none shared beyond formulas and runs of under six words; largest share OAI26lib, 42 of 44 Locators lines; contents compared with OAI26lib: a folder of modules with no table of contents, which the layers group by subject in the order their needs lines force (1 → 2 → 3 → 4–8 → 9 → 10 → 11); with ATG Sections 9–15: no mapping; independent.

Research link: the feedback class is this family's counterpart of the compression lemma of OpenAI, *Arithmetic tensor geometry* (2026), Lemma 10.1, and one of the four classes of that collection's induction on the dimension giving flats over ℚ, which its formal proofs on elliptic L-functions and Tate–Shafarevich groups use; README Summary and Layer 12, ATG Lemma 10.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for 1.4, 8.5, 10.4 and 11.1, declarations of the OpenAI library opened here; 9.3, 10.5, 9.5 and 11.2 are steps of those proofs restated. Field: mathematics. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: rests on DecisionTreeComplexity (main).

## For the human reviewers

- Licence: the three sources are in the repository openai/math (Apache-2.0 by its LICENSE file), unrefereed and machine-written by its own README; the manifest records them with the class of an author's page.
- Reuse: the unit's `eval`, `cost`, `bind`, `eval_bind` and `cost_bind` have the shape of that library's Press/Tree.lean (`Tree.eval`, `Tree.time`, `Tree.bind`) and of the pinned `TauCeti.CompTree`; names and binders differ.
- ArithmeticTensorProductFormulaPartV and ArithmeticTensorProductFormulaPartIX, named in prose in 11.2, 11.3, the consumers and the scope, are designs on the board with no roadmap pull request; their section numbers are those of the designs.
- The forms under meshes (9.5, 11.2) are not library declarations; the README says so, and that their hypothesis (M) is not shown to hold.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bda06a85e417697482e4cdc0187c2973730987cc", "job": "RT-ArithmeticTensorProductFormulaPartVII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
