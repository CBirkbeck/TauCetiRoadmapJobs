<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43220#issuecomment-7974713460 -->
Red team round 1 pass a (claude) of 906c8ef

Verdict: needs_changes

**Source independence:** 10 passages compared with 3 sources, none shared (the longest run is the five words of a formula-bearing phrase on the dictionary's size, ATG line 1917); largest share OAI26lib, 42 of 44 Locators lines; contents compared with OAI26lib: its folder Press is a flat set of files with no table of contents, and the order of Layers 1–11 is forced by their *Needs* lines (1 → 2 → 3 → 4–8 → 9 → 10 → 11): independent.

**Research link:** Layer 11 proves the feedback class of the induction on the dimension in OpenAI's formal library (2026), the counterpart of ATG Lemma 10.1 (Compression to prescribed precision), which ATG uses in its Lemma 11.1 and Section 15.3; rests on the README's Layer 12 and on ATG pp. 39, 51 and 71, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics for OAI26lib (openai/math, unrefereed), which carries 1.4, 8.5 and 11.1 as declarations and 9.3, 10.5, 9.5 and 11.2 as its proofs with the strategy as data; field: mathematics; the pull request's author matches no source author; it serves the family's induction on the dimension.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The remark 11.3 cites the flats of ArithmeticTensorProductFormulaPartIX without the status the filed text gives them

   A reader of 11.3 (first paragraph, line 876) learns only that ArithmeticTensorProductFormulaPartIX §2.2(c) "states" that every ℝ^n carries a flat over ℚ, and so cannot tell whether "11.1 then holds vacuously" describes the collection as it stands or a hypothetical. The filed text (section 11, "What each form gives", board issue 40869) says of the same statement that it is "proved in the collection's Lean development; T2 there", and the package's own table of the filed text records the paragraph as reworded in two other respects only (the sentence on the meshes of Part V, and the renumbering §2(c) → §2.2(c)); the status is dropped without a row. The status is borne out by the text the citation follows: the design of ArithmeticTensorProductFormulaPartIX on the board has, in its §2.2, the locators Induction.lean, Spec.lean and Proof.lean "proved in the collection's Lean development" and the status "(c) T2 given …". A filed status that is left out is a departure although nothing false is asserted. The smallest repair: after "states that every ℝ^n carries a flat over ℚ" add "(proved in the collection's Lean development; T2 there)", as filed.

One finding (R01, P2, a departure from the filed text in the remark 11.3), three small corrections, three format notes. No stated result was found false: every by-hand inequality, every Check and every supplier citation I could open was recomputed or read, and the values are in the tables below.

## C01 — The route of 7.4 bounds a score where the reported number is a bank

In the route of 7.4 (line 541) "a port total is at most #X·loadCap and a score … at most (2·#D + 1)·(k + 1)·2^k·(2^k·loadCap)²; by hand both are below rad" bounds one score, but the summary of 7.3 reports the bank, which is the sum of the scores of the packs over the new lanes y (ArithmeticTensorProductFormulaPartVI §2.7: bank(μ, b) = Σ_y score), and 7.4(i) claims that "the banks are below rad". The claim is true: there are 2^(h+lo) ≤ H packs, so a bank is at most H·(2M + 1)·(k + 1)·M·(M·p^2002)² ≤ H·H·H³ < H⁸ (k + 1 ≤ M, 2^k ≤ M, M³·p^4004 ≤ H). The sentence would say "and a bank, the sum of at most #X/2^k scores, at most #X·(2·#D + 1)·(k + 1)·(2^k·loadCap)²". (The library's proof does the same: it bounds one score and sums, OAI26lib Press/Protocol.lean, summary_eq.)

## C02 — The remark 11.3 uses three sections of ArithmeticTensorProductFormulaPartV that its *Needs* line does not list

The second paragraph of 11.3 (line 878) rests on ArithmeticTensorProductFormulaPartV §§1.3(vi), 2.3(e) and 6.4(e) (the class of prices excludes the n-cube exactly when ℝ^n has no flat; meshes for classes that exclude a cube), while its *Needs* line reads "§§11.1 and 11.2" (line 890); the filed text's Needs of its section 11 names "Part V §§1, 2, 6". No stated result depends on the remark, and the supplier edge to that part already exists through 11.2, so nothing is lost in the order. The line would list them (in the form the two other citations of that part have, while it is a board design), or the Dependencies sentence of 11.3 would say that the three sections are named in the remark only, as the supplier contract for that part already does (line 1008).

## C03 — Two citations of "ArithmeticTensorProductFormulaPartIX §2.1" in Downstream consumers and 11.3 read as settled numbering of a text that is still a design

ArithmeticTensorProductFormulaPartIX and ArithmeticTensorProductFormulaPartV are neither on main nor open roadmap pull requests; their section numbers (IX §§2.1(a), 2.2(c); V §§1.3(vi), 2.3(e), 6.1, 6.4(e)) are those of board designs still in review. I opened the design of Part IX (its §2.1 "The induction step" with clause (a), its §2.2 "Flats over ℚ in every dimension" with clause (c)) and the numbers agree today; ArithmeticTensorProductFormulaPartIV, at its open head, cites the same parts in the filed numbering (§2(a), §10) and says so in its Conventions. A sentence in the Conventions saying which numbering the citations of Parts V and IX follow would keep a reader from searching main for them. Nothing to change in the statements.

## N01 — The manifest's entry for the formal library speaks of "Source lines"; the README calls them "Locators" lines.

## N02 — "Left to other roadmaps" lists ArithmeticTensorProductFormulaPartVI §§2.3–2.7 and 7.1–7.4 (line 963), while the supplier contract lists §§2.3 and 2.5–2.7, 7.1 and 7.4 (lines 1015, 1018); one list would follow the other.

## N03 — "cap" is the constant p^2040 in the Conventions and in 8.1 and 8.3, and a free capacity in 4.1 ("honest … at capacity cap") and 4.3 ("every capacity cap"); 4.3 would say "every capacity, in particular cap".

## Adversarial pass

Suggested.lean declares nothing (table of declarations: empty; its one import is unused by any declaration). The addition's ten declarations are in the last rows. Scale facts used throughout, from ArithmeticTensorProductFormulaPartIV §1.1 at its open head 20ddbb3: g = 10^18, 1 ≤ k ≤ M, M ≥ g, R0 ≥ g·M, R ≥ g·R0, dS ≥ g·R, S = 2^dS, dp = M·S, dH = 10·S², dT = S⁴, r = 2^R, s = 2^S, p = 2^dp, H = 2^dH, T = 2^dT, h = p^10000, P = 2^h·h/s⁴, E = T·P, q = H/p^20.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: hi + lo + bl = dH, lo + bl = log₂ q | definitions | hi = 20·dp, bl = 2000·dp, lo = dH − 2020·dp ≥ 0 as dH = 10·S² ≥ 2020·M·S; log₂ q = dH − 20·dp = lo + bl | holds | none |
| 1.1(i), (ii) | empty tape; one bit used twice for {0,1}² | fee 0: all 2^vol scratches read the element; doubled bit: 01 read by 0 scratches, (i) asks 2^(vol−2); (ii): scratch bits of depth < d number n_pg·d·q | holds; Check separates | none |
| 1.2(i)–(iii) | [l, l); l > h; A = ∅ | [l, l): reserved iff every dictionary has 𝒫; l > h: never (l ≤ h is a clause; library Reserved has `l ≤ h ∧ …`); `Nat.clog 2 0 = 0` (Mathlib `Nat.clog_zero_right`); p·2^(p^500) ≤ 2^(p^512) | holds | none |
| 1.3 identity draft, (i) | λ = 0; n = 0 | clause 6 at λ = 0: budget 0·charge − 1 = 0, the map is input pins and constants, 0 gates by rule 3 of Part IV §3.3; ready encoding on no pins: 1024·0 = 0 gates, map is (P, Q) ↦ (P, Q); audit = empty product 1 = [true]; Run(s, s; 0) false by n > 0; qual(n) = 32rE − n ≤ 64rE | holds | none |
| 1.4 composition | l = 0; clause 6; clause 11 | (n·charge − 1) + (l·charge − 1) + 1 = (n + l)·charge − 1 for n, l ≥ 1, charge ≥ 1; l = 0 gives n·charge > n·charge − 1; width ≤ n·(E/H)·2^(10⁹dp) ≤ E·2^((10⁹+1)dp − dH) ≤ E; fee ≤ n_pg·fl(n)·q = 2k·n·E/p^13 ≤ E; aim − 2E ≥ 32rE; qual(n + l) < qual(n) as n + l ≤ p < 32rE | holds; l > 0 needed by the route | none |
| 2.1(i), Check | parity of two bits | tree of time ≤ 1 everywhere is a leaf or one node with two leaves (a deeper child gives an inbox of time 2), so depends on ≤ 1 bit; parity needs 2 | holds | none |
| 2.2(i), (ii) | n = 0, 1, 2; Q = {T}, T a node | 0 < 1, 1 < 2, 3 < 4; children of T ≠ T so no inbox stays in Q, (ii) vacuous; states {0,1}^(p^4096) and 8·m·q steps are Part IV §9.1's | holds | none |
| 2.3 scan | parity in 𝔽₂; ℓ = 0 | pool: #C leaves + #I·#C·2^ℓ = (1 + #I·2^ℓ)·#C; bits 1, 0, 1: sum 0, finish 1 − 2·0 = 1; ℓ = 0: each lap tree is a leaf on the inbox, new T_c is an old tree | holds | none |
| 2.4(i) | by-hand bounds; clipping | (q/p^300)·p^256 ≤ q; log₂ of the pool bound ≤ 1 + dH + p^256 + (p^32 + 1)(8dH + 1) ≤ p^4096; p^400 + p^32·8dH ≤ p^500; clip(clip(a) + v) = clip(a + v) for min(·, rad); sums 3 + 3 claim 6, not 5 | holds | none |
| 3.2(i), Check | one self-looped position, width 1 | both pins read the one cable: sign [y_out = y_in] gives 1 + 1 = 2 = 2^W; sign (−1)^y gives 1 − 1 = 0 | holds | none |
| 3.4(i), Check | limit 0; exponents −aim and aim − 1 | W ≤ a·W + b·V needs a ≥ 1: a weight has a ≥ 1 (Part VI §1.3); 2^(−aim) ≤ 2^(−aim); 2^(aim−1) − 2^aim·d has absolute value ≥ 2^(aim−1) > 2^(−aim) | holds; sharp | none |
| 3.5 | the format's bounds | rows ≤ n_net = E·s^400/H = progress·(E·s^400/H) at progress 1; j ∈ ℤ(e_net) ⊆ ℤ(E·H^20); load 12·2^bl = 12·p^2000 ≤ p^2001; H/q = 2^hi | consistent | none |
| 4.1 Check (empty tile) | mass 0 | value 1; cash 2^0·1 = 1; Bal at mass 0 for the one-term family 1 by Part IV §2.2(iv) (1 ≤ 2^0, 1 ∈ ℤ); fee fair: 0 ≤ N·0, 0 ≤ x + ε·0 + N·0 + tax (Part VI §3.6) | holds | none |
| 4.2, 4.3 | direction of the comparison of quotes | a quote of Part VI §3.5 at 𝒞_ℚ bounds Σ q·d_p for every price within the costs; Part IV §10.1(c) at μ = 0 and no marked wire asks the same of z; Offers at w = b = cap needs cap ≥ N·mass and cap ≥ B·mass, the two hypotheses of honesty | holds | none |
| 5.2(i), (ii) | m = 0, 1, 2 | m = 0: with a position both sides 0, with none both 1; m = 1: {−1, 0, 1}, 2 not representable; m = 2: 1 = 1 + 2·0 = −1 + 2·1; BooleanCircuitsAndBitArithmetic §4.4(ii) at m − 1: length m, |z| ≤ 2^m − 1 | holds | none |
| 5.3 | bound of a cell's signs | ≤ 2^(Σ mass)·2^(internal width) ≤ 2^(2·pile) < 2^m iff 2·pile < m | holds | none |
| 6.1(i), (ii) | W = 0; W = 1, N = 0 | risk(N, 0) = 0; risk(0, 1) = 3; masses (N + 1)·Σ mass = (N + 1)·2W, plus ⌈log₂ 2^W⌉ = W; cut hypotheses are Part IV §2.2(i) with m = risk, b = budget, z = ζ; L = 1, ζ = 0: budget ≥ 2 and H·(budget + 1) ≥ 3 | holds | none |
| 7.4(i) | rad | port total ≤ H·p^2002 ≤ H² < H⁸; score ≤ (2M + 1)(k + 1)·M·(M·p^2002)²; bank ≤ H·score < H⁸ | holds; the route bounds the score only | C01 |
| 7.5 | number of laps, queries, statistics | 2^(h+lo) ≤ 2^(lo+20dp) ≤ 2^(lo+1700dp) = q/p^300; N₀·2^k ≤ (dH + 1)·M² ≤ p³, p³·p^128 ≤ p^256; 2·#D + N₀ ≤ p^32 | holds | none |
| 8.3 | the piles | mass ≤ 2^k·loadCap ≤ τ·p^2002; N·mass, tax·mass ≤ p^2004 ≤ p^2040; box pile ≤ (2N + 1)·mass ≤ 3τ²·loadCap; cell pile ≤ 3τ³·loadCap ≤ τ^100·progress·p^2001 ≤ p^2002; 2·p^2002 < p^2040; goal − (aim + limit) = aim | holds | none |
| 8.5(i), Checks | x = E/r^4000; r = 128, 129 | goal = 128rE + x ≤ (256·r^4001 + 1)·x ≤ r^4002·x; risk(N, x) = (2N + 3)x ≤ (2τ + 3)x; L·(budget + 1) > r^9991·x; H·(budget + 1) > r^29991·x; r² ≥ 128r + 1: 129² = 16641 ≥ 16513, 128² = 16384 < 16385; hypotheses equal those of the library's theorem step | holds | none |
| 9.1, 9.2 | last = 0; first limit; last phase | steps = cycles at last = 0; base(cycles) = target·s^501, target·s ≥ 2E − s ≥ E; (τ^100)^(l+1) ≤ p from 50100·τ²·S ≤ M·S; i < last: bar(b, i)/r⁶ ≤ ⌊b/r³⌋ as bar ≤ 2b; last: x/4 + last·x/(4r³) + bar/r⁶ ≤ x/2; last = 0: x/4 + x/r⁶ ≤ x/2 | holds | none |
| 9.3, 9.4, 9.5 | k = 0; n + 2 ≤ p | n = 1 + 3·steps ≤ 1 + 1503·S·M < p − 2; strategy class at n = k + 1 > 0 (library: Technique.exists_strategy needs 0 < n); k = 0: Large_0 holds for every property | holds | none |
| 10.3 Checks | quota, precision | n·rent ≤ T²/p⁴; total n·rent + (T² − T²/r^1000) + T²/r^1500 ≤ T² − T²/r^1100 = quota of Part IV §9.1 iff the displayed inequality; qual(n) ≥ 31rE ≥ 10rE, the precision of Feedback in Part IV §6.4 | holds | none |
| 10.4, 10.5 | slots | n + 2 ≤ p: indexing at n < p, composition with l = 1 and n + 1 ≤ p, tasks need n + 1 < p | holds | none |
| 11.1, 11.2 | k = 0; the statement of (F); (M) | (F) of Part IV §8.1 is 11.1 word for word (k ≥ 1, failure of (F_(k+1)), Large_k(Feedback)); library FeedbackAPI has `1 ≤ k`, the instance binds it as `_`; (M) of Part VI §7.1: r ≥ 1, points ≥ max(2, d)^r | holds | none |
| 11.3 | the logic of "no class containing it excludes a cube" | if 𝒞 ⊇ 𝒞_ℚ excluded the n-cube, 𝒞_ℚ would, so ℝ^n would have no flat | holds given the cited sections | R01, C02 |
| 12.1, 12.2 | ATG and OAI26 at their locators | Lemma 10.1: modular k-flat and no (k + 1)-flat, X₀ = C_S·S, X* = 2^(−N)·X₀, 1 ≤ N ≤ a·log h, h ≤ z ≤ c_z·X* (ATG line 1930–1934); V = 2^h, T = 2^((log h)^4), H = h^K, P = V/h^A (ATG line 1754); dictionary of V^o(1) bits (ATG line 1917); Lemma 10.1 applied at ATG lines 2638 and 3597; (15.2) at line 3609 | holds | none |
| addition: `ValuedDecisionTree`, `eval`, `cost`, `bind`, `step`, `subtreesBelow` | leaf; node on v then v again then w | depth 3, costs 1 (v true) and 2 (v false): largest 2; subtreesBelow 0 = [], of a leaf at 1 = one entry, two levels at 2: 1 + 1 + 1 = 3 | definitions are the intended objects | none |
| addition: `eval_bind`, `cost_bind` | T a leaf; wrong cost counting the leaf | (leaf a).bind k = k a: both sides equal; with leaf cost 1 the law would give 1 + cost(k a) | hold | none |
| addition: `length_subtreesBelow_lt` | n = 0, 1; full binary tree | 0 < 1; 1 < 2; 1 + 2·(2^n − 1) = 2^(n+1) − 1 | holds | none |
| addition: `step_iterate_of_cost_le` | leaf, t = 0; node, t = cost | leaf: iterate is the leaf; node: `f^[t+1] x = f^[t] (f x)` moves to the child with cost one less | holds | none |
| addition: comparison trees as the case V = Fin n × Fin n | node 0 1 (leaf a) (leaf b), x = (5, 3) | Tau Ceti `CompTree.eval`: 5 < 3 false, right subtree, b; image: bit false, t₀ = r = leaf b | agree | none |

## Supplier citations

Every section is new, so every cross-roadmap item of a *Needs* line is listed, grouped by the section cited. "IV" is ArithmeticTensorProductFormulaPartIV at its open head 20ddbb3, "VI" is ArithmeticTensorProductFormulaPartVI at its open head 29c6cc1; the other heads are those the section check names below.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4, 3.1, 8.5, 9.1, 9.2 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, open head | yes | the tower and its inequalities |
| 9.4, 9.5, 11.1, 11.2 | ArithmeticTensorProductFormulaPartIV §1.2 and §1.2(i) | yes | yes | four nested eventualities; conjunction and monotonicity |
| 1.3, 1.4, 3.4, 3.5, 8.3, 10.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes | (i) monotone, (ii) sums, (iii) shifts, (v) transitivity with r < min, (vi) far terms |
| 4.1, 4.3, 6.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes | yes | Bal; (i) cut, (ii) transfer, (iii) products, (iv) one term, (v) sums |
| 1.3, 3.1, 3.4, 3.5 | ArithmeticTensorProductFormulaPartIV §3.1 | yes | yes | encodings, Gates |
| 1.3, 1.4, 8.4, 10.3 | ArithmeticTensorProductFormulaPartIV §3.3 | yes | yes | rules 1–4 and readiness (11) with 1024·width |
| 7.3, 8.1 | ArithmeticTensorProductFormulaPartIV §4.2(iv) | yes | yes | batched lookup |
| 1.1, 1.4, 3.3, 10.4 | ArithmeticTensorProductFormulaPartIV §6.1 | yes | yes | n_pg = 2k·(P/q/T) pages, scratch cells (page, j) |
| 10.4 | ArithmeticTensorProductFormulaPartIV §§6.2, 6.4 | yes | yes | plans; Feedback at precision 10·r·E |
| 3.5, 9.1, 10.3, 10.4 | ArithmeticTensorProductFormulaPartIV §6.3 | yes | yes | prepared networks, six directions, coeff_g, unlanings |
| 11.1 | ArithmeticTensorProductFormulaPartIV §8.1 | yes | yes | (F); its status names this roadmap's 11.1 |
| 1.2, 1.3, 2.1, 2.2, 2.4, 8.4, 10.3 | ArithmeticTensorProductFormulaPartIV §9.1 | yes | yes | states of p^4096 bits, keys of p^512 bits, m_in = p^128, 8·m·q steps, quota |
| 10.4, 10.5, 11.1, 11.2 | ArithmeticTensorProductFormulaPartIV §9.4 | yes | yes | Deploy at every scale; the deployment class |
| 4.2 | ArithmeticTensorProductFormulaPartIV §10.1 | yes | yes | quotes with marks |
| 4.1, 4.3 | ArithmeticTensorProductFormulaPartIV §10.2 | yes | yes | keys with bounds w, b; tickets |
| 4.3, 8.5, 9.1, 9.2, 9.4, 9.5 | ArithmeticTensorProductFormulaPartIV §10.3 | yes | yes | sound forms, Offers, the stamp class (N before D, L, H; B after) |
| 3.2, 3.4, 3.5, 6.1, 7.4 | ArithmeticTensorProductFormulaPartVI §§1.2, 1.3 | yes, open head | yes | frames, fabrics; 1.3(i) Σ load = 2W, 1.3(ii) W ≤ potential (a ≥ 1) |
| 7.2, 7.4 | ArithmeticTensorProductFormulaPartVI §1.4 | yes | yes | mixedness |
| 7.1, 7.3, 7.4, 7.5 | ArithmeticTensorProductFormulaPartVI §§1.5, 2.6, 2.7 | yes | yes | repacking (iv); scores, banks, (v) |
| 7.1 | ArithmeticTensorProductFormulaPartVI §§2.3, 2.5 | yes | yes | mixers; the deck of N = (n + l + 1)·2^k |
| 4.1, 4.2, 6.1, 7.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes | yes | markets with positive costs, shapes |
| 4.1, 5.1, 6.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes | yes | layouts, plans, patterns, pulls over C |
| 5.1, 6.1, 7.2 | ArithmeticTensorProductFormulaPartVI §3.3 | yes | yes | validity |
| 7.1, 7.3, 7.4 | ArithmeticTensorProductFormulaPartVI §3.4 | yes | yes | stencils and moves |
| 4.2, 4.3, 6.1 | ArithmeticTensorProductFormulaPartVI §3.5 | yes | yes | 𝒞-quotes, the case 𝒞_ℚ written out |
| 4.1, 4.3, 6.1, 7.2, 8.3 | ArithmeticTensorProductFormulaPartVI §3.6 | yes | yes | fees, fairness with constants (A, B) |
| 5.1, 6.1, 7.2 | ArithmeticTensorProductFormulaPartVI §3.7 | yes | yes | kept widths, best mode, piles, outcomes |
| 8.5, 9.1, 9.4, 9.5, 11.1 | ArithmeticTensorProductFormulaPartVI §3.8 | yes | yes | soundness with C·Σκ + C·(tax + 1)·#positions; strategies with #D_0 ≥ 6, factors 1 and 1/4; the strategy class at n > 0 |
| 11.2 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes | 𝒞-meshes, centre property at 3 |
| 9.5, 11.2 | ArithmeticTensorProductFormulaPartVI §§7.1, 7.4 | yes | yes | (M); (iv′) strategies for every cost under (M); the conclusion under (M) is left to this roadmap there |
| 11.2 | ArithmeticTensorProductFormulaPartV 6.1 (bare) | not on main, no open pull request; a board design in review | not opened here | settled in the last repair (its F01); see For the human reviewers |
| 9.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes, open head 23a8442 | yes | flats, (F_d) |
| 9.4 | ArithmeticTensorPricesPartII §8.4 | yes, open head 571f6d5 | yes | dual-test prices, wire pseudometric |
| 5.2 | BooleanCircuitsAndBitArithmetic §4.4 | yes, open head 9cb6560 | yes | (ii): length m + 1 represents exactly |z| ≤ 2^(m+1) − 1 |
| 2.1, 2.2 | DecisionTreeComplexity Layer 1 (its §1.5, the addition) | Layer 1 on main ends at 1.4; 1.5 is free there, named nowhere in that README, and no other open pull request or package adds it | yes, the unit under `additions/` | reviewed below |

Review of the addition (DecisionTreeComplexity §1.5). It belongs to that roadmap's Layer 1, takes the form of the layer's last unit (a `###` heading with the next id), is stated for any variables V and values α and not for inboxes, and has no record line. Pinned Tau Ceti has `TauCeti.DecisionTree` (V = Fin n, α = Bool, no cost) and `TauCeti.CompTree` with `eval`, `cost`, `bind`, `eval_bind`, `cost_bind` (comparison nodes, inputs in a linear order); neither is the general object, and the unit and the README's contracts say exactly how each is a case. Clauses (b) and (c) have no pinned counterpart. The Lean declarations stand after the supplier file's closing `end`, with fully qualified names; I ran no Lean (this pass is read-only), and the package report records their elaboration on the supplier's file with the unit appended.

Dependency check:

    depcheck: 86 roadmaps, 345 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at 20ddbb3); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
    sections: 0 finding(s) against 51100f35abcb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Headline theorems and padding

Headlines, from the Summary: composition (1.4), one step of a strategy (8.5), the press at one scale (9.3, 10.5), the feedback class (11.1) and its form under meshes (11.2). None is statable at the pins: each needs a scale with its derived numbers, gate counts of maps between encoded types, processors, dictionaries and jobs, which neither pinned library has and which are far more than a few simple definitions. The module docstring names each headline and what it lacks. The file declares nothing, so nothing is padding and there is no `sorry`, `set_option` or sorry'd data.

## Verified sound

- Declarations read: 0 in `Suggested.lean`; 10 in the addition (6 definitions with real bodies, 4 theorems).
- Targets read: 45 sections of the README (1.1–12.2), every line; the addition's unit, every line.
- By-hand inequalities recomputed: 31 (table above); Checks tested: 32 in the README and 3 in the addition's unit, none false, none vacuous.
- Supplier citations checked: 35 rows above, all but the one of ArithmeticTensorProductFormulaPartV opened at the head named.
- Library locators: all 82 files of the folder Press of OAI26lib are in the cache; every declaration name in a Locators line occurs in the file named (the descriptive words in some lines, such as "rows" or "piles", are not names). Statements compared in full with the README: Stage.lean (Sound, Advance, Run), Keys.lean (Reserved, dedicate), Scan.lean (card_hull, processor, scan), Validator.lean (build), Format.lean (Format, Turn, toll), Protocol.lean (cap, goal, Protocol, summary_eq, mixed), Auction.lean (risk, cut), Stock.lean (far), Start.lean (start), Step.lean (step), Tune.lean (complexity, Fits, Tuned, Armed, armed), Iteration.lean (cycles, steps, base, drift, bar, compressed), Compressed.lean, Finale.lean (feedback), FeedbackAPI.lean, Result.lean, Technique.lean (Technique); and, outside Press, Wire/Bus.lean (Ready), Euc/Mesh.lean (MeshAPI), Euc/MeshProof.lean, Stamp.lean, Deploy/Result.lean (deployAPI), TensorPrice/Basic.lean (Laws), T/Exact/Laws.lean (hwAssembled).
- Manuscript locators verified against the printed page numbers: ATG Sections 9.1 (p. 35), 9.2 and Lemma 9.2 (p. 37), 10.1 (p. 38), Lemma 10.1 (p. 39), 10.6 (p. 47), 10.7 (p. 50), Lemma 11.1 (p. 51), 15.3 (p. 71), (15.2) and 15.4 (p. 72); OAI26 Theorem 13.1 (p. 63), Lemma 13.3 (pp. 68–69). 13 of 13 correct.
- Mathlib names in the contracts, at the pin: `Finset.prod_univ_sum`, `Fintype.sum_prod_type`, `Fintype.prod_sum_type`, `Function.extend`, `Function.Injective.extend_apply`, `Function.Embedding.nonempty_of_card_le`, `Nat.clog` (with `Nat.clog_zero_right`), `Nat.card_fun`, `SignType`: all present. Tau Ceti: `TauCeti.DecisionTree` (Combinatorics/DecisionTree/Basic.lean) and `TauCeti.CompTree` with the five declarations named (Combinatorics/ComparisonTree/Basic.lean): present, with the node convention the README states (left subtree when x i < x j).
- Ownership: the conclusion under (M) is left to this roadmap by ArithmeticTensorProductFormulaPartVI (its Scope and the Remark of its 7.1); the feedback class is stated in ArithmeticTensorProductFormulaPartIV §8.1 and proved here; a search of main and of every open roadmap pull request for query trees, decision trees with values, reserved slots and honest sellers finds no other owner. Policy: no pull-request number, process word, machine path, `lemma`, gap wording or algorithm in the README, the Lean file or the unit; the pull request changes only the package folder.
- Filed text: 12 sections compared; departures: R01.

Source independence: 10 passages compared with 3 sources, none shared (the longest run is the five words of a formula-bearing phrase on the dictionary's size, ATG line 1917); largest share OAI26lib, 42 of 44 Locators lines; contents compared with OAI26lib: its folder Press is a flat set of files with no table of contents, and the order of Layers 1–11 is forced by their *Needs* lines (1 → 2 → 3 → 4–8 → 9 → 10 → 11): independent.

Research link: Layer 11 proves the feedback class of the induction on the dimension in OpenAI's formal library (2026), the counterpart of ATG Lemma 10.1 (Compression to prescribed precision), which ATG uses in its Lemma 11.1 and Section 15.3; rests on the README's Layer 12 and on ATG pp. 39, 51 and 71, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics for OAI26lib (openai/math, unrefereed), which carries 1.4, 8.5 and 11.1 as declarations and 9.3, 10.5, 9.5 and 11.2 as its proofs with the strategy as data; field: mathematics; the pull request's author matches no source author; it serves the family's induction on the dimension.

## Not verifiable

- The two claims of 11.3 about Deploy/Scan.lean (prefix sums) and Deploy/Code.lean (codes decoded in 2^24·(1 + bits) gates): these two files of OAI26lib are not in the cache. They are named in an outline only.
- ArithmeticTensorProductFormulaPartV §§1.3(vi), 2.3(e), 6.1 and 6.4(e): that part's design is not in the checkout I may read; what 11.2 uses of it (the definition of a mesh) I checked against ArithmeticTensorProductFormulaPartVI §6.1, which the README says is the same notion.
- Elaboration of the addition's Lean declarations: no Lean was run in this pass.
- The T2 routes of 3.5, 4.2, 4.3, 5.1, 7.5, 8.2–8.4, 10.2 and 10.3 below the statements named: read as far as the README's Locators lines say, not proof by proof.

## Questions for the author

- In 7.3 the summary is "reduced modulo rad"; the filed text says "as numbers below rad", and the library builds it with a filling map whose equality with the true sums is the lemma summary_eq. Is the reduction modulo rad the library's map, or would "clipped at rad", as for the design's level, be the faithful description? Since 7.4 shows the sums are below rad, no statement depends on the answer.

## Source issues

- none

## For the human reviewers

- ArithmeticTensorProductFormulaPartV is neither on main nor an open pull request (a board design in review, not in the merge order). Its two citations on the *Needs* line of 11.2 and in the Layer 11 Dependencies are in the bare form, which the tools read as no edge; the last repair settled this as not actionable until that part is submitted.
- ArithmeticTensorProductFormulaPartIX, named as the consumer and in the remark 11.3, is likewise a board design only; its section numbers are those of that design.
- Licence: all three sources are in the repository openai/math (Apache-2.0 by its LICENSE file), unrefereed and, by its own README, machine-produced; the manifest records them with the class of an author's page.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "906c8efddab6b4930d407583df600fb9685f014b", "job": "RT-ArithmeticTensorProductFormulaPartVII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
