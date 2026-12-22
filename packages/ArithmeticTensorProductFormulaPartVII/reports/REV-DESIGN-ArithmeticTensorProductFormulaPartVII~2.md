<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42389#issuecomment-7958890712 -->
Review (claude) of f1821f1

Verdict: accepted

**Source independence:** 21 passages compared with 3 sources (the docstrings and statements of 18 library files at their declarations, ATG Lemma 10.1 and display (15.2), OAI26 Theorem 13.1 and Lemma 13.3), none shared beyond formulas and the titles of the two lemmas; largest share OAI26lib, 135 of 157 locators as I counted them (file names against printed numbers); contents compared with OAI26lib: it is a folder of modules with no table of contents, and the layers group its files by subject, not in an order it prints: independent.

**Research link:** the feedback class is the counterpart of the compression lemma of OpenAI, *Arithmetic tensor geometry* (2026), Lemma 10.1, and one of four inputs of that collection's induction giving flats over ℚ in every dimension, which its formal proofs about elliptic L-functions and Tate–Shafarevich groups take as given; README Summary, Layer 12 and ATG Lemma 10.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics, since every headline (1.4, 8.5, 9.3, 10.5, 11.1) is a declaration of the OpenAI library's Press folder, opened here, and the manuscripts are unrefereed preprints. Field: mathematics. Personal mathematics: the sources' author is OpenAI; no match with the pull request's author. Fit: rests on DecisionTreeComplexity and BooleanCircuitsAndBitArithmetic.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. The one finding of the first review is repaired: section 4.2 now states the filed implication, which is the direction the library has, and its route proves that direction only. The fifteen sections sampled this round agree with the library files at their locators, the passages the repair added (the digit range of 8.1, the capacity and pile inequalities of 8.3) are true as recomputed, and the citations of Parts IV, V, VI and IX, which the first review could not open, now resolve against those parts' designs. There are two small corrections and one format note, none blocking.

## Repair of the first review, finding by finding

- **F01 (P2), section 4.2 stated an equivalence — repaired.** 4.2(i) now reads: "every quote x in the sense of ArithmeticTensorProductFormulaPartVI §3.5 is a quote (ArithmeticTensorProductFormulaPartIV §10.1) for the request with one demand wire per pair (slot, port) …". The route takes a price and a real y ≥ 0 satisfying the hypotheses of Part IV §10.1(c), observes that every supply of a shape's market has positive cost, and applies the tile's quote; no converse is claimed. This is the filed statement (the filed text, §4, statement (i), board issue 40869) and the library's `quote` in Pr/Sale.lean. The plan's entry for 4.2 says the same. The pattern "exactly when" occurs in the README now only twice, both true: in the Check of 1.2 on empty ranges (the library's `Reserved` at l = h is "every dictionary has the property") and in 11.3, for the exclusion of a cube, which is ArithmeticTensorProductFormulaPartV §2.3(e).
- **C01 (labels) — repaired.** Conventions: "the balance certificate of ArithmeticTensorProductFormulaPartIV §2.2"; route of 6.1: "ArithmeticTensorProductFormulaPartIV §2.2(v) over the 2^W assignments". The Part IX labels became §2.1, §2.1(a) and §2.2(c), which are headings and clauses of Part IX's design (opened; see the table of citations).
- **C02 (digit planes, capacities) — repaired.** 8.1: "a digit index below cap: the digit gates of 5.2 are taken with m = cap"; 8.3 has the by-hand chain, recomputed below.
- **C03 (contract of BooleanCircuitsAndBitArithmetic §4.4(ii)) — repaired.** "the signed-digit strings of length m + 1 represent exactly the integers z with |z| ≤ 2^(m+1) − 1, used for m ≥ 1 with m − 1 in place of its m".
- **C04 — no change was asked.** The three names of the Summary are the filed ones, and all three exist as roadmaps (two in open pull requests, one on main).
- **N01, N02 — repaired.** "the section this roadmap adds"; the manifest's locator for the library and the References entry list the nine further files.

## C01 — The fairness, soundness and strategies taken from Part VI are stated there for a pseudometric family 𝒞, and this README never says that it takes 𝒞 to be the family of prices

A reader who opens ArithmeticTensorProductFormulaPartVI §3.6 or §3.8 from 4.1, 7.2, 8.5 or 9.1 finds "fair for 𝒞" and "sound for 𝒞, a cost, weights and a factor", with 𝒞 a parameter, and has to infer which family is meant. Only one choice makes 8.5 work: the seller of 4.3 gives fees whose price clause holds for the quotes of Part IV §10.1, that is for quotes against prices over ℚ, so the clause (bound) of a protocol must quantify over fees fair for 𝒞_ℚ. For a smaller family there are more quotes, fewer fair fees and a weaker soundness, which 8.5 could not use; the same holds for the hypothesis "for every map N there is a strategy for N" of 9.5.

Part VI's Conventions say that "the family's statements about prices are those for 𝒞 = 𝒞_ℚ", and its 3.5 gives the price form of a quote beside the general one, so nothing here is false. One sentence in the Conventions of this README would settle it: the quotes, fair fees, sound moves and strategies of Part VI are taken for 𝒞 = 𝒞_ℚ, the wire pseudometrics of dual-test prices over ℚ, and (M) is its (M_𝒞) for that family. With that sentence the fees that 4.3 produces are exactly the ones the bound of 7.2 and 8.5 quantifies over.

## C02 — Section 7.3 defines the summary "as numbers below rad" before anything shows the sums are below rad

In 7.3 the summary "gives each old base β the total of the widths at each port … and … the bank of μ_t at β …, as numbers below rad". A total is a sum of widths, and that it is below rad is the first claim of 7.4, proved there from the load cap. As written, the definition of 7.3 is of an object that exists only by 7.4. The library defines the entry as the sum reduced modulo rad (Pr/File.lean, `fill`) and proves afterwards that no reduction occurs (Pr/Protocol.lean, `summary_eq`). Saying "reduced modulo rad" in 7.3, or "which are below rad by 7.4", removes the circle; 7.4's sentence "the values of the summary are the true sums" then says what it means to say.

## N01 — 11.2 cites the mesh of Part V §6.1, while the hypothesis (M) it assumes is stated in Part VI §7.1 with the mesh of Part VI §6.1

The two definitions agree (involutions that are connected, and a point at mean distance at most 3 whenever every step has length at most 1; I compared them), and the filed text has the citation of Part V, so nothing changes. A clause "(the mesh of ArithmeticTensorProductFormulaPartVI §6.1 is the same notion)" would spare a reader the comparison.

## Adversarial table

"Lib" is the library file opened at the locator (OAI26lib, commit 25d68c0). The rows are the sampled sections, the headline theorems and the passages the repair changed.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2 slots, reserved properties | [l, l); l > h; split at m; A = ∅ | [l, l): agreement on no key, so reserved iff every dictionary has 𝒫; l > h: excluded by l ≤ h; (i) D₀ = first witness at slots < m, second elsewhere: a key of slot in [l, m) reads the first, in [m, h) the second; (iii) ⌈log₂ 0⌉ = 0 ≤ p^500. Lib: Pr/Keys.lean `Reserved` (l ≤ h and a witness), `Reserved.and` (the same split), `dedicate` (clog of card A ≤ p^500, n < p, key of (n, code)) | holds | none |
| 1.3 soundness, Advance, Run | identity draft at λ = 0; Run at n = 0 | width 0 ≤ 0·charge; gate budget 0·charge − 1 = 0 (truncated); audit of the empty family = 1 = [true]; Run(s, s; 0) false as 0 < n fails; qual(n) ≤ aim. Lib: Pr/Stage.lean `Draft.Sound` (eleven fields in the README's order), `Advance`, `Run` (0 < n), `audit`; Wire/Bus.lean `Ready` (1024·width) | holds | none |
| 1.4 composition (headline) | l = 0; seed and fee counts | l = 0: (n·charge − 1) + 0 + 1 = n·charge > n·charge − 1; n·charge ≤ E iff 2^((10⁹+1)·dp) ≤ H, and dH = 10·S² ≥ (10⁹+1)·M·S as S ≥ g³·M; fee ≤ 2k·(P/q/T)·n·(T²/p^13)·q = 2kn·E/p^13 ≤ E; aim − 2E ≥ 32rE ≥ qual(n) | holds | none |
| 2.1 query trees | parity of two bits; constants; grafting | parity: 2 queries on each path; time ≤ 1 everywhere forces a leaf or a node with two leaves (a subtree at an answer some inbox gives has time 0 there, so is a leaf), hence dependence on one bit; graft: time adds. Lib: Pr/Tree.lean `Tree.time_bind` (sum of the two times), `Read.const` (0), `Read.bit` (1), `Read.bind`, `Read.pair`, `Read.pi` (Σ_i m_i) | holds | none |
| 2.3 scans | pool count; parity on 1, 0, 1 | pool: #C leaves, then at most #C·2^ℓ per lap, total (1 + #I·2^ℓ)·#C; parity: 1 + 0 + 1 = 0 in 𝔽₂, finish 1 − 2·0 = 1. Lib: Pr/Scan.lean `scan` (the same bound against 2^stateBits, the two time hypotheses, output finish(code(Σ f_i))) | holds | none |
| 2.4 validators | budgets; clipping; claims | (q/p^300)·p^256 = q/p^44 ≤ q ≤ 8mq for m ≥ 1; states (rad + 1)^(#K+1); accumulator min(sum, rad), and a report entry is < rad, so a sum ≥ rad never equals it; 3 + 3 = 6 ≠ 5; log₂ #(A × reports) ≤ p^400 + p^32·8·dH ≤ p^500. Lib: Pr/Check.lean `clip`, `finish_clip`, `scan_check` (laps ≤ q/p^300, #K ≤ p^32, arity ≥ 1); Pr/Validator.lean `build` (clog card A ≤ p^400, card S ≤ maxInputs = p^128, S nonempty, n < p) | holds | none |
| 3.2 rows, eval | one self-looped position of width 1 | two assignments; sign [y_out = y_in]: 1 + 1 = 2 = 2^W; sign (−1)^(y_out): 1 − 1 = 0; bound 2^1. Lib: Pr/Row.lean `Frame.feed` (out reads (z, d), in reads (send_(d,in) z, d)), `eval`, `abs_eval_le` (2^W under ternary gates) | holds | none |
| 3.3 lines, letters | zero exterior; index count | zero block ↦ 0 by the fixed bijection, so all socket data 0; lo + bl = dH − 20·dp = log₂ q. Lib: Pr/Line.lean `Lines.spot` (a, t + s), `Thin`, `ext` (0 where no line); Pr/Block.lean `grid`, `blockEquiv` with `zero`, `air` | holds | none |
| 3.5 the seed | hypotheses; loads | #D ≤ M, an embedding of the six directions, a, b ≤ M, limit ≥ E·s^500; format n = hi, progress 1, one socket name; load = 12·2^bl at every position; children sum to g(υ₀, x) exactly. Lib: Pr/Start.lean `start` (these hypotheses, Advance on slot 0 of length 1, clause 11 by `Near.refl`), `big` = E·s^500; Pr/Seed.lean `load` (12·L), `eval` | holds | none |
| 4.2 quotes (repaired) | one supply s–t of cost γ > 0, demand 1; zero demand | tile quotes are x ≥ γ; a price with d_p(s, t) ≤ γ and any y ≥ 0 give 1·d_p ≤ γ ≤ x + 0·y; zero demand: 0 ≤ x. A market of Part VI §3.1 (all costs > 0, connected along supplies) is a market of Part IV §10.1 with no marked wire | holds | none |
| 5.3 digits of the raw row | bound of a sign | product of node tables ≤ 2^(Σ mass) ≤ 2^pile, at most 2^pile assignments of the bundle, so ≤ 2^(2·pile) < 2^m when 2·pile < m. Lib: Pr/Cell.lean `gate_bound` (2^(pile + pile)); Pr/Digit.lean `Exchange.next` (pile·2 < n, sum over one index below n per cell) | holds | none |
| 6.1 auction and cut | risk; cut at ζ = 0, L = 1, N = 0, W = 1 | risk(N, 0) = 0, risk(0, 1) = 1 + 2 = 3; low: 3 ≤ budget + 1, so budget ≥ 2; high: 3 ≤ H·(budget + 1); Part IV §2.2(i) at m = risk gives the two stated hypotheses. Lib: Pr/Auction.lean `risk`, `backed` (ternary row, N·mass ≤ cap, tax·mass ≤ cap), `cut` (goal, budget, digits for accepted z, low, high) | holds | none |
| 7.3 survey, vote, design | what the summary is past rad | entry = (Σ over lanes) mod rad in the library; statistics are 2·#D ports and N₀ mixers; vote = a fixed index of least total bank. Lib: Pr/File.lean `fill`; Pr/Survey.lean `record`, `vote`, `wins_vote`, `totals`, `pattern` | holds for valid inputs | C02 |
| 7.4 voted repacking | totals and scores | port total ≤ 2^(hi+lo)·loadCap ≤ H·p^2002 < H⁸; score ≤ (2·#D + 1)·(k + 1)·2^k·(2^k·loadCap)² (roles, levels, at most 2^k heads, packet sum ≤ 2^k·loadCap). Lib: Pr/Protocol.lean `summary_eq`, `good`, `small`, `load`, `W`, `safe`, `mixed`, `net_eq`, `valid` | holds | none |
| 8.1 draft of a layer (repaired) | digit range; filter; statistics | m = cap = p^2040 and 2·pile < cap (8.3); filter = window and the two invoice totals ≤ budget; invoice has six fields (lo, hi, positive part, negative part, kept width in each mode); mode 1 iff its kept width is smaller. Lib: Pr/Protocol.lean `cap` ("stamp capacity and digit count"), `Digit`; Pr/Cashier.lean `Field`, `pick`, `within`; Pr/Branch.lean `Seed`, `exponent` (default outside the radius), `legal`; Pr/Layer.lean `jobs` | holds | none |
| 8.3 children of legal branches (repaired) | τ = 10⁶, progress = 1; general | mass ≤ 2^k·loadCap ≤ τ·loadCap = 10⁶·p^2001 ≤ p^2002; N·mass ≤ 10^12·p^2001 and tax·mass ≤ p^2003, both ≤ p^2040; box pile ≤ (2τ + 1)·τ·loadCap ≤ 3τ²·loadCap; cell pile ≤ 3τ³·loadCap = 3·10^18·p^2001 ≤ τ^100·p^2001 = next loadCap ≤ p^2002; 2·pile ≤ 2·p^2002 < p^2040. General: τ ≤ τ^100·progress ≤ p. Lib: Pr/Protocol.lean `mass_le` (τ·loadCap), `backed`, `pile` (4τ²·loadCap per box, next loadCap per cell), `digits` (pile·2 < cap), `near` | holds | none |
| 8.5 one step (headline) | x = E/r^4000 | goal = 128rE + x ≤ r^4002·x for r ≥ 257; risk(N, x) = (2N + 3)·x ≤ (2τ + 3)·x; L·(budget + 1) > r^9991·x; #(B × Z) ≤ progress·(E·s^400/H)·H/p^2000 as 2^(hi+lo) = H/p^2000 | holds | none |
| 9.2, 9.3 iteration, compression at one scale (headline) | first limit; exponents | target·s ≥ 2E − s ≥ E; 100·τ·steps ≤ 50100·τ²·S ≤ M·S = dp; (l + 1)·k₀ ≤ 501·S·τ² ≤ 20·M·S = hi; last phase: bar/4 + bar/r⁶ ≤ x/2; n = 1 + 3·steps, n + 2 ≤ p. Lib: Pr/Iteration.lean `compressed` (n = 1 + 3·steps) | holds | none |
| 9.4 the library's form | k = 0; order of choices | Large_0 holds for every property (no scale of dimension 0); rates from the stamp class, strategy from the strategy class at n = k + 1 > 0, M ≥ Θ⁸, any R0 and R, taxes at L = r^10000 and H = r^30000, dS ≥ every tax, so tax ≤ dS ≤ p; τ = Θ. Lib: Pr/Tune.lean `armed` (exactly this order, no bound on k), `Tuned`, `Fits`; Pr/Technique.lean `Technique` (0 < n, no flat in dimension n) | holds | none |
| 10.5 feedback at one scale (headline) | precision; quota | 32rE − n ≥ 31rE ≥ 10rE for n < p; n·rent + T²/r^1500 + T²/r^1100 ≤ T²/r^1000 against the quota T² − T²/r^1100 of Part IV Layer 9 | holds | none |
| 11.1 feedback class (headline) | k = 0; the bound k ≥ 1 | at k = 0 vacuous; the statement is Part IV §8.1 (F) word for word. Lib: Pr/FeedbackAPI.lean (k, 1 ≤ k, no flat in dimension k + 1 give Large k Feedback); Pr/Result.lean (the bound bound to `_`; `Tune.compressed`, `DeployAPI.large`, `feedback`) | holds | none |
| 11.2 under meshes (headline) | which family; k = 0 | (M) is Part VI §7.1 at 𝒞_ℚ; Part VI §7.4(iv′) gives a strategy for 𝒞_ℚ at every cost, the hypothesis of 9.5; k = 0 vacuous | holds as an implication | C01, N01 |
| contract of BooleanCircuitsAndBitArithmetic §4.4(ii) (repaired) | m = 1, 2 | its m = 0: length 1, |z| ≤ 1; its m = 1: length 2, |z| ≤ 3, and 3 = 1 + 2·1 | holds | none |

## Supplier citations of the changed sections and of the sampled sections

The designs of Parts IV, VI and IX were read at the board heads the repair report names (8454ed2, 231d097, f36aa42), Part V's design as first submitted (f44aa4b). None of the four is accepted yet.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 6.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes, "2.2 Balance certificates" | yes: (i) the cut with z + m ≤ L·(b + 1) and z + L·m ≤ H·(b + 1); (iii) products; (v) sums at ⌈log₂ #J⌉ | label repaired |
| 1.2, 2.4 | ArithmeticTensorProductFormulaPartIV §9.1 | yes | yes: m_in = p^128, keys of p^512 bits, states of p^4096 bits, output after 8·m·q steps, a job of size σ runs at arity σ + 1 | — |
| 1.3, 3.4, 8.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes: (i) monotone, (ii) sums, (iii) shifts, (v) transitivity below both, (vi) far terms | — |
| 3.5, 9.1 | ArithmeticTensorProductFormulaPartIV §6.3 | yes | yes: prepared networks, unlanings, coeff_g and g(υ, x) = Σ_j 2^j·coeff_g | — |
| 4.2 | ArithmeticTensorProductFormulaPartIV §10.1 | yes | yes: (c), quotes with a real y ≥ 0 and mark allowance μ | — |
| 4.2 | ArithmeticTensorProductFormulaPartVI §§3.1 and 3.5 | yes | yes: markets with all costs positive; the quote of a layout and a demand, in general for a family 𝒞 and beside it for prices | C01 |
| 4.1, 8.3 | ArithmeticTensorProductFormulaPartVI §3.6 | yes, "3.6 Fees and fairness" | yes: Σ_a φ(a) ≤ A·mass and the price clause with ε·mass + A·κ + B | stated for a family 𝒞: C01 |
| 4.1, 4.3, 8.5, 9.1, 9.4 | ArithmeticTensorProductFormulaPartIV §§10.2 and 10.3 | yes | yes: keys with bounds w, b; sound forms with (total), (balance), (widths), (price); Offers for w ≥ N·mass and b ≥ B·mass; the stamp class with N before D, L, H and B after | — |
| 3.2, 6.1, 7.4 | ArithmeticTensorProductFormulaPartVI §§1.2–1.5 | yes | yes: frames, good fabrics, 1.3(i) Σ load = 2W, 1.3(ii) W ≤ potential, mixed fabrics, 1.5(iv) repacking | — |
| 7.1, 7.3, 7.4 | ArithmeticTensorProductFormulaPartVI §§2.3–2.7 | yes | yes: mixers of type (n, h, k, l), the deck of (n + l + 1)·2^k mixers, scores, banks, 2.7(v) the mixed repacking by a least bank | — |
| 7.3, 8.1 | ArithmeticTensorProductFormulaPartIV §4.2(iv) | yes, in "4.2 Stable sorting, forward fill and batched lookup" | yes | — |
| 7.2, 8.5, 9.1, 9.4, 11.1 | ArithmeticTensorProductFormulaPartVI §§3.3, 3.4, 3.7 and 3.8 | yes | yes: validity, stencils and moves, piles and outcomes, soundness with (valid) and (bound) and the constant C, strategies with factors 1 and 1/4, the strategy class 3.8(f) | stated for a family 𝒞: C01 |
| 9.5, 11.2 | ArithmeticTensorProductFormulaPartVI §§7.1 and 7.4 | yes | yes: (M) is (M_𝒞) at 𝒞_ℚ; 7.4(iv′) under (M) every cost has a strategy for 𝒞_ℚ | Part VI's scope leaves the conclusion under (M) to this roadmap |
| 11.2 | ArithmeticTensorProductFormulaPartV §6.1 | yes, "6.1 Meshes" | yes | N01 |
| 10.4, 11.1 | ArithmeticTensorProductFormulaPartIV §§6.4, 8.1 and 9.4 | yes | yes: 6.4 defines Feedback(c) (its heading is "The compression property"); 8.1 (F) is the statement of 11.1; Deploy(c) holds at every scale | — |
| 11.3 (prose) | ArithmeticTensorProductFormulaPartV §§1.3(vi), 2.3(e), 6.4(e) | yes | yes: 𝒞_ℚ excludes the k-cube exactly when (F_k) fails; meshes for a class that excludes a cube | — |
| 11.3, Downstream consumers (prose) | ArithmeticTensorProductFormulaPartIX §§2.1 and 2.2 | yes | yes: 2.1(a) the step given (F), (S), (D), (B); 2.2(c) a flat over ℚ on every ℝ^k; (L) in 2.1 | Part IX cites this roadmap's 11.1(i), which exists |
| 5.2 | BooleanCircuitsAndBitArithmetic §4.4 | yes, at its open head | yes: (ii), as the first review read it | — |
| 9.4 | ArithmeticTensorPricesPartII §8.4; ArithmeticTensorProductFormulaPartIII §2.1 | yes, at their open heads | yes, as the first review read them | — |
| 2.1, 2.2 | DecisionTreeComplexity §1.5 | not yet: the planned addition; Layer 1 on main ends at 1.4 and 1.5 is free | written out in the contracts; (a), (b), (c) are what 2.1 and 2.2 use | the package writes it |

## Checks of direction and of sections

The dependency check places the roadmap after BooleanCircuitsAndBitArithmetic and reports "depcheck: 80 roadmaps, 295 edges, 0 problem(s)": no UPWARD and no CYCLE line.

The section check reports 112 lines, all of the kind UNRESOLVED, none of the kinds CYCLE, HELD, NO-NEEDS or UNSECTIONED: 110 read "no roadmap has that name" (57 for Part IV, 52 for Part VI, 1 for Part V) and 2 read "DecisionTreeComplexity §1.5: mentioned in the README, never defined". They are true of the tree as it is: Parts IV, V and VI are designs on the board, neither on main nor in an open pull request, and the addition is written at the package stage. No edit of this README clears them, and I resolved each cited id by hand against those designs (table above).

Duplication audit. Query trees, decision trees with values in a set, the count of subtrees and the run of a tree occur in no roadmap on main or in an open pull request; no other roadmap adds a section 1.5 to DecisionTreeComplexity. The pinned Tau Ceti has `TauCeti.DecisionTree`, `eval` and `depth` (TauCeti/Combinatorics/DecisionTree/Basic.lean), cited as the Boolean case and not restated. Mathlib names opened at the pin: `Finset.prod_univ_sum` (Algebra/BigOperators/Ring/Finset.lean), `Fintype.sum_prod_type` and `Fintype.prod_sum_type` (Data/Fintype/BigOperators.lean), `Function.extend` and `Function.Injective.extend_apply` (Logic/Function/Basic.lean), `Function.Embedding.nonempty_of_card_le` (Data/Fintype/EquivFin.lean), `Nat.clog` and `Nat.clog_of_right_le_one` (Data/Nat/Log.lean), `Nat.card_fun` (SetTheory/Cardinal/Finite.lean). The overlap report lists no pull request that changes this roadmap, no dropped id and no second copy.

Overlap check: read BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalization, ArithmeticTensorProductFormulaPartIII, NoPatchRuleByDiagonalizationPartIV, ArithmeticTensorProductFormula, CommunicationComplexity, ComparisonSortingAndSelection, ArithmeticTensorPrices; signed digits are owned by BooleanCircuitsAndBitArithmetic §4.4, flats by ArithmeticTensorProductFormulaPartIII §2.1, comparison trees by ComparisonSortingAndSelection (a different object, as the Scope says); the protocols of CommunicationComplexity are two-party communication trees, another object under the same word, and that roadmap says it does not treat decision trees; nothing else shared. Within the family, the press under (M) is owned here alone (Part VI's scope hands it over), and meshes are defined in both Part V §6.1 and Part VI §6.1, which is a matter for those two designs.

Source independence: 21 passages compared with 3 sources (the docstrings and statements of 18 library files at their declarations, ATG Lemma 10.1 and display (15.2), OAI26 Theorem 13.1 and Lemma 13.3), none shared beyond formulas and the titles of the two lemmas; largest share OAI26lib, 135 of 157 locators as I counted them (file names against printed numbers); contents compared with OAI26lib: it is a folder of modules with no table of contents, and the layers group its files by subject, not in an order it prints: independent.

Research link: the feedback class is the counterpart of the compression lemma of OpenAI, *Arithmetic tensor geometry* (2026), Lemma 10.1, and one of four inputs of that collection's induction giving flats over ℚ in every dimension, which its formal proofs about elliptic L-functions and Tate–Shafarevich groups take as given; README Summary, Layer 12 and ATG Lemma 10.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics, since every headline (1.4, 8.5, 9.3, 10.5, 11.1) is a declaration of the OpenAI library's Press folder, opened here, and the manuscripts are unrefereed preprints. Field: mathematics. Personal mathematics: the sources' author is OpenAI; no match with the pull request's author. Fit: rests on DecisionTreeComplexity and BooleanCircuitsAndBitArithmetic.

## Verified sound

- Sampled sections (15 of 15): 1.2, 1.3, 2.1, 2.3, 2.4, 3.2, 3.3, 3.5, 5.3, 6.1, 7.3, 7.4, 8.1, 9.4 and 11.1 agree with the library files at their locators, in statement and hypotheses (rows above). The author flagged no locator as unverified.
- The repaired passages: 4.2(i) and its route, the Conventions on cap, 8.1, the by-hand chain of 8.3 with its two new needs (7.1 and ArithmeticTensorProductFormulaPartVI §3.6, both used and both present in Layer 8's Dependencies and in the plan), the contract line of BooleanCircuitsAndBitArithmetic, the Part IX labels.
- Constants and structures opened in the library for these: `Format` (n ≤ hi, 1 ≤ progress ≤ p, the bounds on bases, width, directions and socket names, loadCap = progress·p^2001), `Turn` (10⁶ ≤ τ ≤ M, τ^100·progress ≤ p, the six sets, 2^k ≤ τ, n = h + k, walks), `Protocol` (all clauses of 7.2), `Tape.fee_le` (1.1(ii)), `Tape.fiber` (1.1(i)).
- Layer 12: ATG Lemma 10.1 on printed page 39 with X₀ = C_S·S and N ≤ a·log h (ATG lines 1930–1933), display (15.2) on page 72 (ATG line 3609); OAI26 Theorem 13.1 on page 63 and Lemma 13.3 on page 68 (OAI26 lines 2918, 3177). The other locators of 12.1 carry the first review's line numbers and were not reopened.
- Every Check of the sampled sections and of 5.2, 8.5, 9.2 and 10.3 was evaluated and is true (values in the table).
- No machine path, pull-request number, LaTeX delimiter, `set_option` or gap token in the README, the plan or the manifest. A design has no Lean file: this lane does not elaborate, and nothing was elaborated.
- Downstream use: the feedback class (11.1, consumed by ArithmeticTensorProductFormulaPartIX §2.1), 7 clauses: strategy class → ArithmeticTensorProductFormulaPartVI §3.8(f); stamp class → ArithmeticTensorProductFormulaPartIV §10.3; deployment class → ArithmeticTensorProductFormulaPartIV §9.4; k ≥ 1 → stated; no flat on ℝ^(k+1) → ArithmeticTensorProductFormulaPartIII §2.1 with ArithmeticTensorPricesPartII §8.4; Large_k → ArithmeticTensorProductFormulaPartIV §1.2; Feedback → ArithmeticTensorProductFormulaPartIV §6.4.
- Downstream use: one step of a strategy (8.5), 6 clauses: sound move → ArithmeticTensorProductFormulaPartVI §3.8(d), at 𝒞_ℚ (C01); size bound τ → stated, with 7.1; fitting offers → ArithmeticTensorProductFormulaPartIV §10.3; stocks and their stages → 3.4; limits x and y → stated; Advance on three slots → 1.3 and 8.4.
- Downstream use: the form under meshes (11.2), 4 clauses: (M) → ArithmeticTensorProductFormulaPartVI §7.1; meshes → ArithmeticTensorProductFormulaPartV §6.1; stamp and deployment classes → ArithmeticTensorProductFormulaPartIV §§10.3 and 9.4; Feedback at Large_k → as above.
- Filed text: 12 sections compared; departures: none. §4(i) is carried as filed after the repair; §§1–3 and 5–12 are carried in sections 1.1–1.4, 2.1–2.4, 3.1–3.5, 5.1–5.3, 6.1, 7.1–7.5, 8.1–8.5, 9.1–9.5, 10.1–10.5, 11.1–11.3 and 12.1–12.2 with their statuses (T1, T2, "proved in the library", "written here"). The filed sentence that the form under meshes "is Part VI §1's statement" is carried as ownership here, which is where Part VI's design places it. Beyond the filed text: 1.1(ii), 9.3, 10.5, the Checks, the digit range of 8.1 and the inequalities of 8.3, all true.

## Not verifiable

- The designs of Parts IV, V, VI and IX are under review and can still change; every id cited from them was confirmed at the heads named above, not at accepted texts.
- The proofs beneath the T2 statements (3.5, 4.3, 5.1, 8.2, 8.3, 10.2, 10.3) were read at their statements and main steps, as the README says of itself; the library was not built.
- The design's correctness lemma in Pr/Design.lean and the files Pr/Path.lean, Pr/Maps.lean, Pr/Builder.lean and Pr/Cache.lean were read by statement only.
- Automatic checks set aside as false positives: none. The 112 unresolved lines of the section check are true of the tree and are recorded above.

## Source issues

- none

## For the human reviewers

- Order: the design cites Parts IV, V and VI, which are board designs still under review, not in the merge order. It should enter the order after all three, with its citations resolved again then.
- Content: by the README's own 11.3, the headline 11.1 holds vacuously once Part IX §2.2(c) is proved, and the hypothesis (M) of 11.2 is not known to hold. Both are as filed.
- Licence: the manifest records the three sources as `author-page`; they are files of the openai/math repository under Apache-2.0, as its `version_note` says.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f1821f16e01349d4aedf295aa3676940ea198886", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartVII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
