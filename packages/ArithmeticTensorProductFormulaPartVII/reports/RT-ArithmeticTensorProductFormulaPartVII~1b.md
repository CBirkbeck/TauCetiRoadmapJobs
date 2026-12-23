<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43220#issuecomment-7974842051 -->
Red team round 1 pass b (claude) of 906c8ef

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources (the docstrings of Stage, Keys, Tune, Protocol, Compressed, Step, Format and Technique in OAI26lib beside the Conventions, 1.2, 1.3, 7.2, 9.1 and 9.2; ATG Lemma 10.1, Section 9.1 and display (15.2) beside 12.1 and 12.2; OAI26 Lemma 13.3 beside 12.1), none shared beyond formulas and glosses of under a dozen words; largest share OAI26lib, 42 of 44 locator lines; contents compared with OAI26lib: a folder of modules with no printed order, which the layers group by subject along its import order; with ATG (Sections 9–15): no mapping; independent.

**Research link:** the feedback class is this family's counterpart of the compression lemma of OpenAI, *Arithmetic tensor geometry* (2026), Lemma 10.1, and one of the four classes of that collection's induction on the dimension giving flats over ℚ, which its formal proofs on elliptic L-functions and Tate–Shafarevich groups use; README Summary and Layer 12, ATG Lemma 10.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for 1.4, 8.5, 10.4 and 11.1, declarations of the OpenAI library opened here; 9.3, 10.5, 9.5 and 11.2 are steps of those proofs restated. Field: mathematics. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: rests on DecisionTreeComplexity (main).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The needs line of 11.2 and the Layer 11 Dependencies cite `ArithmeticTensorProductFormulaPartV 6.1`, a section of a roadmap that has no text on main, in an open pull request or in the merge order, and they cite it without a section sign, so that the tools read the id as this roadmap's own 6.1

   Re-raised: F01

   Why it matters. An implementer of 11.2 is sent to a section nobody can open, and the merge order built from the needs lines gets a false edge from 11.2 to this roadmap's 6.1 (the auction) in place of the supplier edge that is written. With the sign the section check answers that no roadmap has that name; without it the check is silent, which is why the two lines pass today.

   How I know. The README has "ArithmeticTensorProductFormulaPartV 6.1" on the needs line of 11.2 (line 868) and in the Dependencies of Layer 11 (line 900); every other cross-roadmap id on those two lines carries its sign. This roadmap has a section 6.1 (line 460). ArithmeticTensorProductFormulaPartV is not a folder of the content repository's main branch, is not among the 81 open heads I was given, and is not a line of the merge order (ArithmeticTensorProductFormulaPartVII is line 552; Parts III, II, VI and IV of the family are lines 527, 529, 530 and 551, and there is no line for Part V). The dependency check prints `depcheck: 86 roadmaps, 345 edges, 0 problem(s)` and the section check `sections: 0 finding(s)`, reading Parts IV, VI, III, ArithmeticTensorPricesPartII and BooleanCircuitsAndBitArithmetic at their heads and naming no Part V: the edge is not tested by either.

   Why the earlier reason does not settle it. The last repair kept the bare form because the signed form is refused while Part V has no pull request, and left the choice to the maintainers. That treats the edge as needed. It is not: 11.2 uses a mesh only through the hypothesis (M), and (M) is stated in full by ArithmeticTensorProductFormulaPartVI §7.1 with the 𝒞-mesh of ArithmeticTensorProductFormulaPartVI §6.1, which I read at that roadmap's open head: connected involutions of a nonempty finite set with the centre property at 3, (M_𝒞) asking max(2, d)^r points for every r ≥ 1, and (M) its case 𝒞 = 𝒞_ℚ. The README says the same in 11.2 itself ("the same notion"), and both sections are already on the needs line. So the statement and the route of 11.2 are complete from ArithmeticTensorProductFormulaPartIV §§1.2(i) and 9.4, ArithmeticTensorProductFormulaPartVI §§6.1, 7.1 and 7.4, and §§9.5 and 10.4 here.

   The smallest repair. Delete "ArithmeticTensorProductFormulaPartV 6.1" from the needs line of 11.2 and from the Dependencies of Layer 11. In the statement of 11.2 keep the filed reference to Part V as prose that asks nothing of it, for instance "a mesh (the 𝒞-mesh of ArithmeticTensorProductFormulaPartVI §6.1 at 𝒞 = 𝒞_ℚ, the notion that the family's Part V is to state for classes of pseudometrics)". Under `## Exact supplier contracts`, the heading "From TauCetiRoadmap.ArithmeticTensorProductFormulaPartV" then lists nothing that is used: turn its one bullet into a sentence of the remark 11.3 or of the scope paragraph (line 964 already says that ArithmeticTensorProductFormulaPartVI §6.1 states the same notion). Tested on the instance that refuted the original: after the deletion every cross-roadmap id on the two lines has a sign and a roadmap the checks can open, and 11.2 reads no section of this roadmap's Layer 6. The filed text's citation "a mesh (Part V §6)" is followed to where its content is stated today; its row in the repair's table says so.

**Summary.** One finding, three small corrections and two format notes. The mathematics holds on every instance I computed, and the statements agree with the library declarations I opened (30 files of the Press folder and its specification files, at the commit the README names). The finding is the supplier edge to ArithmeticTensorProductFormulaPartV on the needs line of 11.2, which can be removed inside this package.

## C01 — The remark 11.3, the consumers' list and the scope paragraph give section numbers of two roadmaps that have no README a reader can open

11.3 cites ArithmeticTensorProductFormulaPartV §§1.3(vi), 2.3(e) and 6.4(e) and ArithmeticTensorProductFormulaPartIX §§2.1(a) and 2.2(c) (lines 876–885), the consumers' list ArithmeticTensorProductFormulaPartIX §2.1 (line 945), and the contracts ArithmeticTensorProductFormulaPartV §§1.3(vi), 2.3(e), 6.4(e) (line 1008). Neither roadmap is on main or in an open pull request; the numbers are those of designs still under review, and a renumbering there leaves these pointers wrong with nothing to show it. The filed text gives them in the filer's numbering (Part V §§1(vi), 2(e), 6(e); Part IX §2(a), (c)).

Would it suit to name each statement by its content beside the number ("the statement of ArithmeticTensorProductFormulaPartIX that every ℝ^n carries a flat over ℚ"), so that the remark stays readable if the number moves? Nothing in a statement or a route depends on these pointers: 11.3 is a remark and its needs line cites 11.1 and 11.2 only.

## C02 — The route of 7.4 bounds a score where the reported number is a bank

7.4(i) says that the port totals and the banks are below rad, and its route then bounds "a score" by (2·#D + 1)·(k + 1)·2^k·(2^k·loadCap)². By ArithmeticTensorProductFormulaPartVI §2.7 the bank of a mixer at a base is the sum of the scores of the packs over the 2^(h + lo) new lanes, and the summary of 7.3 reports banks. The claim is true: 2^(h + lo) ≤ 2^(hi + lo) = H/p^2000, loadCap ≤ p^2002 and #D, k + 1, 2^k ≤ M ≤ p give a bank at most (H/p^2000)·3p·p·p·(p·p^2002)² ≤ H·p^2010 < H² < rad. Add the factor 2^(h + lo) to the sentence, or say "a bank is at most 2^(h + lo) scores".

## C03 — The needs lines of 2.1 and 2.2 name a whole layer of DecisionTreeComplexity where one section is used

2.1 and 2.2 use grafting, the count of subtrees and the run of a tree, all in the unit this package adds as DecisionTreeComplexity §1.5; their needs lines read "DecisionTreeComplexity Layer 1" (lines 171 and 188), while the Dependencies of Layer 2 and the contracts give §1.5. A reader of the needs line alone is sent to certificates and sensitivity as well. Once the unit stands in the supplier (it is applied before the port), write `DecisionTreeComplexity §1.5` on both lines.

## N01 — `Suggested.lean` imports `Mathlib.Analysis.InnerProductSpace.PiL2` and declares nothing

The docstring explains the import by the space on which the flats of 9.4 and 11.1 live; no line of the file uses it. Harmless; it may go.

## N02 — "§2.1 there" and "§9.1 there" in the module docstring of `Suggested.lean`

Six citations in the docstring use "there" for ArithmeticTensorProductFormulaPartIV. They are prose, not needs lines, and are clear in context; the full name would match the README.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(i), (ii) | I = ∅; one bit used twice for X = {0,1}² | fee 0 and 2^vol scratches read the one element; with a repeated bit only 00 and 11 are read, 01 by 0 scratches against 2^(vol − 2) | holds; distinctness needed | none |
| 1.2(i)–(iii) | [l, l); l > h; A = ∅; n = 0 | reserved in [l, l) iff every dictionary has 𝒫; never for l > h; `Nat.clog 2 0 = 0` at the pin; slot 0 also holds the keys off the image, which the witness leaves free | holds | none |
| 1.3 clauses 1–11, 1.3(i) | identity draft at λ = 0 and λ > 0 | width 0 ≤ 0, 0 tests, empty tape, Gates with 0·charge − 1 = 0 for a projection, audit = empty product 1 = [true], clause 11 reflexive; qual(n) = 32rE − n ≤ 64rE | holds; Run(s, s; 0) false by n > 0 | none |
| 1.4 | l = 0; n + l = p; the two logarithms | l = 0: gates (n·charge − 1) + 0 + 1 = n·charge > n·charge − 1, and qual(n + 0) is not below qual(n); width ≤ n·(E/H)·2^(10⁹·dp) ≤ E since (10⁹ + 1)·M·S ≤ 10·S²; fee ≤ 2k·n·E/p^13 ≤ E; 64rE − 2E ≥ 32rE; p < 32rE so qual is not truncated | holds with l > 0 | none |
| 2.1, 2.2(i), 2.3 | parity of two bits; n = 0, 1, 2; A = C = 𝔽₂ | read in 2, not in 1 (a tree of time ≤ 1 is a leaf or one node); 0 < 1, 1 < 2, 3 < 4; pool (1 + 2·#I)·2; bits 1, 0, 1 give sum 0 and output 1 | holds | none |
| 2.4(i) | sums ≥ rad; the two by-hand bounds | clip(clip(a) + v) = clip(a + v); a sum ≥ rad equals no report; (q/p^300)·p^256 ≤ q; log₂ of the pool ≤ 1 + dH + p^256 + (p^32 + 1)(8·dH + 1) ≤ p^4096; p^400 + p^32·8·dH ≤ p^500 | holds | none |
| 3.2(i) | one self-looped position, width 1 | sign [y_out = y_in]: eval 2 = 2^W; sign (−1)^(y_out): 1 − 1 = 0 | holds, sharp | none |
| 3.4(i) | limit 0, exponent −aim and aim − 1 | a ≥ 1 in a weight, so potential 0 forces W = 0; 2^(−aim) is aim-close to 0; 2^(aim − 1) is at distance ≥ 2^(aim − 1) from every multiple of 2^aim | holds, sharp | none |
| 3.5, 9.2 First | limit base(cycles) | target·s^501 = (E/r^4000)·s^501 ≥ E·s^500 as s ≥ r^4000; H/q = 2^(20·dp) = 2^hi slices | holds | none |
| 4.1 (good panel) | the empty tile | mass 0, value 1, cash 1, Bal at mass 0 by the one-term rule, fee 0 fair: 0 ≤ N·0 and 0 ≤ x + ε·0 + N·0 + tax | holds | none |
| 4.2(i) | direction of the inclusion | a price admissible in the stamp market's quote is within every cost, the shape's supplies all having cost > 0; right side x + 0·y | every quote of the tile is a quote of the request, the direction 4.3 needs for (price) | none |
| 5.2(i), (ii) | m = 0, 1, 2 | m = 0: only 0, empty sum; m = 1: −1, 0, 1 and not 2; m = 2: 1 = 1 + 2·0 = −1 + 2·1; with a position and m = 0 both sides are 0, with none both are 1 | holds; strict bound needed | none |
| 5.3 | size of a cell's sign | 2^(Σ mass)·2^(bundle width) ≤ 2^(2·pile) < 2^m when 2·pile < m | holds | none |
| 6.1(i), (ii) | W = 0; W = 1, N = 0, L = 1, ζ = 0 | risk(N, 0) = 0, risk(0, 1) = 3; first clause budget ≥ 2, second H·(budget + 1) ≥ 3; unaccepted families have cash 0 | holds | none |
| 7.4, 7.5 | sizes against rad and the hypotheses of 2.4 | port total ≤ H·p^2002 < H⁸; bank ≤ H·p^2010 (C02); laps 2^(h + lo) ≤ 2^(lo + 20·dp) ≤ q/p^300 = 2^(lo + 1700·dp); N₀·2^k·p^128 ≤ p^3·p^128 ≤ p^256 | holds | C02 |
| 8.3 | masses and piles | box mass ≤ τ·p^2002 ≤ p^2003; N·mass, tax·mass ≤ p^2004 ≤ p^2040; cell pile ≤ 3τ³·loadCap ≤ next loadCap ≤ p^2002; 2·pile < cap; goal − (aim + limit) = aim | holds | none |
| 8.5 | x = E/r^4000; ρ = 1 and 1/4 | goal = 128rE + x ≤ r^4002·x when r² ≥ 128r + 1; risk ≤ (2τ + 3)x; L·(budget + 1) > r^9991·x; H·(budget + 1) > r^29991·x; additive terms ≤ 2M·x/r⁹ + E·s^400·p³/p^2000 ≤ x/r⁶ | holds | none |
| 9.2 Advance, Cycle, Finish | last = 0; i < last; i = last | (τ^100)^(l+1) ≤ 2^(100·τ·steps) ≤ p as 50100·τ² ≤ M; (l + 1)·k₀ ≤ 501·S·τ² ≤ 20·M·S; i < last: bar/r⁶ ≤ 2x/r⁶ ≤ x/r³; last: x/4 + last·x/(4r³) + bar/r⁶ ≤ x/2; cycles·(last + 1) = steps | holds | none |
| 9.3, 9.4, 9.5 | k = 0; order of the choices | n = 1 + 3·steps, n + 2 ≤ p; the strategy class is asked at n = k + 1 > 0; N before the strategy, the taxes after R, dS after the taxes, as the stamp class allows (N before D, L, H; B after) | holds for every k | none |
| 10.3, 10.4 | quota; precision | n·rent + (T² − T²/r^1000) + T²/r^1500 ≤ T² − T²/r^1100 iff n·rent + T²/r^1500 + T²/r^1100 ≤ T²/r^1000, true as n·rent ≤ T²/p⁴; qual(n) ≥ 31rE ≥ 10rE; the run has n + 1 ≤ p − 1 slots | holds | none |
| 11.1, 11.2 | k = 0; k ≥ 1 | no scale has dimension 0, so Large_0 holds of everything; the library's instance ignores 1 ≤ k and passes the failure of a flat to the compression only | holds | R01 on the needs line |
| DecisionTreeComplexity §1.5 (the added unit) | a leaf; the tree v, v, w; cost counting the leaf; n = 0, 1, 2 | bind at a leaf is k a, cost 0 + cost(k a); depth 3 against largest cost 2; a leaf-counting cost breaks additivity at a leaf; 0 < 1, 1 < 2, 3 < 4 positions | holds; the comparison with comparison trees sends (i, j), l, r to the node (i, j) with t₀ = r, t₁ = l, as the pinned `TauCeti.CompTree.eval` branches | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.1 | yes, at its open head | yes | pages (n_pg = 2k·(P/q/T)), exteriors, scratches (n_sc = T²/r^2000), taggable workers |
| 1.2 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, at its open head | yes | processors (n_st = p^4096, output after 8·m·q steps), dictionaries (n_key = p^512, m_in = p^128), jobs, uses, tasks, quota = T² − T²/r^1100 |
| 1.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes, at its open head | yes | closeness ≈_z with (i) monotone, (ii) sums, (iii) shifts, (v) transitivity below both, (vi) far terms |
| 1.3 | ArithmeticTensorProductFormulaPartIV §3.1 | yes, at its open head | yes | encodings, width, Gates(f, k) |
| 1.3 | ArithmeticTensorProductFormulaPartIV §3.3 | yes, at its open head | yes | rules (1)–(4) composition, pairing, free maps, one gate; (11) ready encodings at 1024·width |
| 1.3 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, at its open head | yes | processors (n_st = p^4096, output after 8·m·q steps), dictionaries (n_key = p^512, m_in = p^128), jobs, uses, tasks, quota = T² − T²/r^1100 |
| 1.4 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, at its open head | yes | scale: free values, derived numbers and their relations (g = 10^18, dp = M·S, dH = 10·S², q = H/p^20) |
| 1.4 | ArithmeticTensorProductFormulaPartIV §2.1 | yes, at its open head | yes | closeness ≈_z with (i) monotone, (ii) sums, (iii) shifts, (v) transitivity below both, (vi) far terms |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.3 | yes, at its open head | yes | rules (1)–(4) composition, pairing, free maps, one gate; (11) ready encodings at 1024·width |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.1 | yes, at its open head | yes | pages (n_pg = 2k·(P/q/T)), exteriors, scratches (n_sc = T²/r^2000), taggable workers |
| 2.1 | DecisionTreeComplexity Layer 1 | Layer 1 on main; the unit used is the added §1.5 | yes, in the added unit | (a) grafting, (b) fewer than 2^n positions at depth below n, (c) the run; N01 |
| 2.1 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, at its open head | yes | processors (n_st = p^4096, output after 8·m·q steps), dictionaries (n_key = p^512, m_in = p^128), jobs, uses, tasks, quota = T² − T²/r^1100 |
| 2.2 | DecisionTreeComplexity Layer 1 | Layer 1 on main; the unit used is the added §1.5 | yes, in the added unit | (a) grafting, (b) fewer than 2^n positions at depth below n, (c) the run; N01 |
| 2.2 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, at its open head | yes | processors (n_st = p^4096, output after 8·m·q steps), dictionaries (n_key = p^512, m_in = p^128), jobs, uses, tasks, quota = T² − T²/r^1100 |
| 2.4 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, at its open head | yes | processors (n_st = p^4096, output after 8·m·q steps), dictionaries (n_key = p^512, m_in = p^128), jobs, uses, tasks, quota = T² − T²/r^1100 |
| 3.1 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, at its open head | yes | scale: free values, derived numbers and their relations (g = 10^18, dp = M·S, dH = 10·S², q = H/p^20) |
| 3.1 | ArithmeticTensorProductFormulaPartIV §3.1 | yes, at its open head | yes | encodings, width, Gates(f, k) |
| 3.2 | ArithmeticTensorProductFormulaPartVI §1.2 | yes, at its open head | yes | frames, good frames, fabrics, send maps |
| 3.2 | ArithmeticTensorProductFormulaPartVI §1.3 | yes, at its open head | yes | load, W, potential a·W + b·V with a ≥ 1, b ≥ 0; (i) Σ load = 2W, (ii) W ≤ potential |
| 3.3 | ArithmeticTensorProductFormulaPartIV §6.1 | yes, at its open head | yes | pages (n_pg = 2k·(P/q/T)), exteriors, scratches (n_sc = T²/r^2000), taggable workers |
| 3.4 | ArithmeticTensorProductFormulaPartIV §2.1 | yes, at its open head | yes | closeness ≈_z with (i) monotone, (ii) sums, (iii) shifts, (v) transitivity below both, (vi) far terms |
| 3.4 | ArithmeticTensorProductFormulaPartIV §3.1 | yes, at its open head | yes | encodings, width, Gates(f, k) |
| 3.4 | ArithmeticTensorProductFormulaPartVI §1.2 | yes, at its open head | yes | frames, good frames, fabrics, send maps |
| 3.4 | ArithmeticTensorProductFormulaPartVI §1.3 | yes, at its open head | yes | load, W, potential a·W + b·V with a ≥ 1, b ≥ 0; (i) Σ load = 2W, (ii) W ≤ potential |
| 3.5 | ArithmeticTensorProductFormulaPartIV §2.1 | yes, at its open head | yes | closeness ≈_z with (i) monotone, (ii) sums, (iii) shifts, (v) transitivity below both, (vi) far terms |
| 3.5 | ArithmeticTensorProductFormulaPartIV §3.1 | yes, at its open head | yes | encodings, width, Gates(f, k) |
| 3.5 | ArithmeticTensorProductFormulaPartIV §6.3 | yes, at its open head | yes | prepared networks (six directions, e_net = E·s^400, n_net = e_net/H), unlanings, coeff_g, g(υ, x) |
| 3.5 | ArithmeticTensorProductFormulaPartVI §1.2 | yes, at its open head | yes | frames, good frames, fabrics, send maps |
| 3.5 | ArithmeticTensorProductFormulaPartVI §1.3 | yes, at its open head | yes | load, W, potential a·W + b·V with a ≥ 1, b ≥ 0; (i) Σ load = 2W, (ii) W ≤ potential |
| 4.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes, at its open head | yes | Bal_(L,H,m) with (i) cut, (ii)–(v) transfer, products, one term, sums |
| 4.1 | ArithmeticTensorProductFormulaPartIV §10.2 | yes, at its open head | yes | keys with bounds w, b, forms, tickets t_F |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes, at its open head | yes | markets (costs > 0, connected) and shapes R, L, C, T |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes, at its open head | yes | layouts, traces, routes, plans, patterns, boxes and cells |
| 4.1 | ArithmeticTensorProductFormulaPartVI §3.6 | yes, at its open head | yes | fees (widths, counter) and fairness with constants A, B |
| 4.2 | ArithmeticTensorProductFormulaPartIV §10.1 | yes, at its open head | yes | markets, requests, quotes z with mark allowance μ |
| 4.2 | ArithmeticTensorProductFormulaPartVI §3.1 | yes, at its open head | yes | markets (costs > 0, connected) and shapes R, L, C, T |
| 4.2 | ArithmeticTensorProductFormulaPartVI §3.5 | yes, at its open head | yes | 𝒞-quotes; at 𝒞_ℚ the quote against prices |
| 4.3 | ArithmeticTensorProductFormulaPartIV §2.2 | yes, at its open head | yes | Bal_(L,H,m) with (i) cut, (ii)–(v) transfer, products, one term, sums |
| 4.3 | ArithmeticTensorProductFormulaPartIV §10.2 | yes, at its open head | yes | keys with bounds w, b, forms, tickets t_F |
| 4.3 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, at its open head | yes | sound forms (total, balance, widths, price), Offers(M, D, N, L, H, B), the stamp class with N before D, L, H and B after |
| 4.3 | ArithmeticTensorProductFormulaPartVI §3.5 | yes, at its open head | yes | 𝒞-quotes; at 𝒞_ℚ the quote against prices |
| 4.3 | ArithmeticTensorProductFormulaPartVI §3.6 | yes, at its open head | yes | fees (widths, counter) and fairness with constants A, B |
| 5.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes, at its open head | yes | layouts, traces, routes, plans, patterns, boxes and cells |
| 5.1 | ArithmeticTensorProductFormulaPartVI §3.3 | yes, at its open head | yes | valid patterns |
| 5.1 | ArithmeticTensorProductFormulaPartVI §3.7 | yes, at its open head | yes | kept widths, best mode (1 iff kept_1 < kept_0), pile, outcomes |
| 5.2 | BooleanCircuitsAndBitArithmetic §4.4 | yes, at its open head | yes | (ii): strings of length m + 1 represent exactly the z of absolute value at most 2^(m+1) − 1 |
| 6.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes, at its open head | yes | Bal_(L,H,m) with (i) cut, (ii)–(v) transfer, products, one term, sums |
| 6.1 | ArithmeticTensorProductFormulaPartVI §1.2 | yes, at its open head | yes | frames, good frames, fabrics, send maps |
| 6.1 | ArithmeticTensorProductFormulaPartVI §1.3 | yes, at its open head | yes | load, W, potential a·W + b·V with a ≥ 1, b ≥ 0; (i) Σ load = 2W, (ii) W ≤ potential |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes, at its open head | yes | markets (costs > 0, connected) and shapes R, L, C, T |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes, at its open head | yes | layouts, traces, routes, plans, patterns, boxes and cells |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.3 | yes, at its open head | yes | valid patterns |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.5 | yes, at its open head | yes | 𝒞-quotes; at 𝒞_ℚ the quote against prices |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.6 | yes, at its open head | yes | fees (widths, counter) and fairness with constants A, B |
| 6.1 | ArithmeticTensorProductFormulaPartVI §3.7 | yes, at its open head | yes | kept widths, best mode (1 iff kept_1 < kept_0), pile, outcomes |
| 7.1 | ArithmeticTensorProductFormulaPartVI §1.5 | yes, at its open head | yes | repacking along an additive bijection; (iv) keeps goodness, W, potentials |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.3 | yes, at its open head | yes | mixers of type (n, h, k, l) |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.5 | yes, at its open head | yes | the deck of N = (n + l + 1)·2^k mixers |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.6 | yes, at its open head | yes | dispersion and its comparison between mixers |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.7 | yes, at its open head | yes | score, bank, and (v) the repacking by a least bank is mixed |
| 7.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes, at its open head | yes | markets (costs > 0, connected) and shapes R, L, C, T |
| 7.1 | ArithmeticTensorProductFormulaPartVI §3.4 | yes, at its open head | yes | windows, stencils with walks, moves |
| 7.2 | ArithmeticTensorProductFormulaPartVI §1.3 | yes, at its open head | yes | load, W, potential a·W + b·V with a ≥ 1, b ≥ 0; (i) Σ load = 2W, (ii) W ≤ potential |
| 7.2 | ArithmeticTensorProductFormulaPartVI §1.4 | yes, at its open head | yes | packet errors, loss, mixed fabrics |
| 7.2 | ArithmeticTensorProductFormulaPartVI §3.3 | yes, at its open head | yes | valid patterns |
| 7.2 | ArithmeticTensorProductFormulaPartVI §3.6 | yes, at its open head | yes | fees (widths, counter) and fairness with constants A, B |
| 7.2 | ArithmeticTensorProductFormulaPartVI §3.7 | yes, at its open head | yes | kept widths, best mode (1 iff kept_1 < kept_0), pile, outcomes |
| 7.3 | ArithmeticTensorProductFormulaPartIV §4.2(iv) | yes, at its open head | yes | (iv) batched lookup with its gate count |
| 7.3 | ArithmeticTensorProductFormulaPartVI §1.5 | yes, at its open head | yes | repacking along an additive bijection; (iv) keeps goodness, W, potentials |
| 7.3 | ArithmeticTensorProductFormulaPartVI §2.6 | yes, at its open head | yes | dispersion and its comparison between mixers |
| 7.3 | ArithmeticTensorProductFormulaPartVI §2.7 | yes, at its open head | yes | score, bank, and (v) the repacking by a least bank is mixed |
| 7.3 | ArithmeticTensorProductFormulaPartVI §3.4 | yes, at its open head | yes | windows, stencils with walks, moves |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.2 | yes, at its open head | yes | frames, good frames, fabrics, send maps |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.3 | yes, at its open head | yes | load, W, potential a·W + b·V with a ≥ 1, b ≥ 0; (i) Σ load = 2W, (ii) W ≤ potential |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.4 | yes, at its open head | yes | packet errors, loss, mixed fabrics |
| 7.4 | ArithmeticTensorProductFormulaPartVI §1.5 | yes, at its open head | yes | repacking along an additive bijection; (iv) keeps goodness, W, potentials |
| 7.4 | ArithmeticTensorProductFormulaPartVI §2.6 | yes, at its open head | yes | dispersion and its comparison between mixers |
| 7.4 | ArithmeticTensorProductFormulaPartVI §2.7 | yes, at its open head | yes | score, bank, and (v) the repacking by a least bank is mixed |
| 7.4 | ArithmeticTensorProductFormulaPartVI §3.4 | yes, at its open head | yes | windows, stencils with walks, moves |
| 7.5 | ArithmeticTensorProductFormulaPartVI §1.5 | yes, at its open head | yes | repacking along an additive bijection; (iv) keeps goodness, W, potentials |
| 7.5 | ArithmeticTensorProductFormulaPartVI §2.6 | yes, at its open head | yes | dispersion and its comparison between mixers |
| 7.5 | ArithmeticTensorProductFormulaPartVI §2.7 | yes, at its open head | yes | score, bank, and (v) the repacking by a least bank is mixed |
| 8.1 | ArithmeticTensorProductFormulaPartIV §4.2(iv) | yes, at its open head | yes | (iv) batched lookup with its gate count |
| 8.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes, at its open head | yes | closeness ≈_z with (i) monotone, (ii) sums, (iii) shifts, (v) transitivity below both, (vi) far terms |
| 8.3 | ArithmeticTensorProductFormulaPartVI §3.6 | yes, at its open head | yes | fees (widths, counter) and fairness with constants A, B |
| 8.4 | ArithmeticTensorProductFormulaPartIV §3.3 | yes, at its open head | yes | rules (1)–(4) composition, pairing, free maps, one gate; (11) ready encodings at 1024·width |
| 8.4 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, at its open head | yes | processors (n_st = p^4096, output after 8·m·q steps), dictionaries (n_key = p^512, m_in = p^128), jobs, uses, tasks, quota = T² − T²/r^1100 |
| 8.5 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, at its open head | yes | scale: free values, derived numbers and their relations (g = 10^18, dp = M·S, dH = 10·S², q = H/p^20) |
| 8.5 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, at its open head | yes | sound forms (total, balance, widths, price), Offers(M, D, N, L, H, B), the stamp class with N before D, L, H and B after |
| 8.5 | ArithmeticTensorProductFormulaPartVI §3.8 | yes, at its open head | yes | (d) sound moves with the bound factor·potential + C·Σκ + C·(tax + 1)·#positions; (e) strategies with factors 1 and 1/4, #D_0 ≥ 6; (f) the strategy class at n > 0 |
| 9.1 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, at its open head | yes | scale: free values, derived numbers and their relations (g = 10^18, dp = M·S, dH = 10·S², q = H/p^20) |
| 9.1 | ArithmeticTensorProductFormulaPartIV §6.3 | yes, at its open head | yes | prepared networks (six directions, e_net = E·s^400, n_net = e_net/H), unlanings, coeff_g, g(υ, x) |
| 9.1 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, at its open head | yes | sound forms (total, balance, widths, price), Offers(M, D, N, L, H, B), the stamp class with N before D, L, H and B after |
| 9.1 | ArithmeticTensorProductFormulaPartVI §3.8 | yes, at its open head | yes | (d) sound moves with the bound factor·potential + C·Σκ + C·(tax + 1)·#positions; (e) strategies with factors 1 and 1/4, #D_0 ≥ 6; (f) the strategy class at n > 0 |
| 9.2 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, at its open head | yes | scale: free values, derived numbers and their relations (g = 10^18, dp = M·S, dH = 10·S², q = H/p^20) |
| 9.2 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, at its open head | yes | sound forms (total, balance, widths, price), Offers(M, D, N, L, H, B), the stamp class with N before D, L, H and B after |
| 9.4 | ArithmeticTensorProductFormulaPartIV §1.2 | yes, at its open head | yes | Large_k as four nested eventualities; (i) conjunction and monotonicity |
| 9.4 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, at its open head | yes | sound forms (total, balance, widths, price), Offers(M, D, N, L, H, B), the stamp class with N before D, L, H and B after |
| 9.4 | ArithmeticTensorProductFormulaPartVI §3.8 | yes, at its open head | yes | (d) sound moves with the bound factor·potential + C·Σκ + C·(tax + 1)·#positions; (e) strategies with factors 1 and 1/4, #D_0 ≥ 6; (f) the strategy class at n > 0 |
| 9.4 | ArithmeticTensorPricesPartII §8.4 | yes, at its open head | yes | dual-test prices on a set of sites over K, d_p(a, b) = p(E_ab(2)); laws (a), compactness and insertion (c) |
| 9.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes, at its open head | yes | flats over K₀, (F_d): a dual-test price over ℚ on ℝ^d with the Euclidean distance as wire pseudometric |
| 9.5 | ArithmeticTensorProductFormulaPartIV §1.2 | yes, at its open head | yes | Large_k as four nested eventualities; (i) conjunction and monotonicity |
| 9.5 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, at its open head | yes | sound forms (total, balance, widths, price), Offers(M, D, N, L, H, B), the stamp class with N before D, L, H and B after |
| 9.5 | ArithmeticTensorProductFormulaPartVI §3.8 | yes, at its open head | yes | (d) sound moves with the bound factor·potential + C·Σκ + C·(tax + 1)·#positions; (e) strategies with factors 1 and 1/4, #D_0 ≥ 6; (f) the strategy class at n > 0 |
| 9.5 | ArithmeticTensorProductFormulaPartVI §7.1 | yes, at its open head | yes | (M_𝒞) and (M) = (M_𝒞) at 𝒞_ℚ, max(2, d)^r points; its Remark leaves the conclusion to this roadmap |
| 9.5 | ArithmeticTensorProductFormulaPartVI §7.4 | yes, at its open head | yes | (iv′) under (M) every cost has a strategy for 𝒞_ℚ |
| 10.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes, at its open head | yes | closeness ≈_z with (i) monotone, (ii) sums, (iii) shifts, (v) transitivity below both, (vi) far terms |
| 10.3 | ArithmeticTensorProductFormulaPartIV §3.3 | yes, at its open head | yes | rules (1)–(4) composition, pairing, free maps, one gate; (11) ready encodings at 1024·width |
| 10.3 | ArithmeticTensorProductFormulaPartIV §6.3 | yes, at its open head | yes | prepared networks (six directions, e_net = E·s^400, n_net = e_net/H), unlanings, coeff_g, g(υ, x) |
| 10.3 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, at its open head | yes | processors (n_st = p^4096, output after 8·m·q steps), dictionaries (n_key = p^512, m_in = p^128), jobs, uses, tasks, quota = T² − T²/r^1100 |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.1 | yes, at its open head | yes | pages (n_pg = 2k·(P/q/T)), exteriors, scratches (n_sc = T²/r^2000), taggable workers |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.2 | yes, at its open head | yes | commands and plans |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.3 | yes, at its open head | yes | prepared networks (six directions, e_net = E·s^400, n_net = e_net/H), unlanings, coeff_g, g(υ, x) |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.4 | yes, at its open head | yes | Feedback(c) at precision 10·r·E, worker and unlaning independent of g |
| 10.4 | ArithmeticTensorProductFormulaPartIV §9.4 | yes, at its open head | yes | Deploy(c), which holds at every scale; the deployment class |
| 10.5 | ArithmeticTensorProductFormulaPartIV §9.4 | yes, at its open head | yes | Deploy(c), which holds at every scale; the deployment class |
| 11.1 | ArithmeticTensorProductFormulaPartIV §1.2(i) | yes, at its open head | yes | Large_k as four nested eventualities; (i) conjunction and monotonicity |
| 11.1 | ArithmeticTensorProductFormulaPartIV §8.1 | yes, at its open head | yes | (F): for k ≥ 1, failure of (F_(k+1)) gives Large_k(Feedback); its status names 11.1 here |
| 11.1 | ArithmeticTensorProductFormulaPartIV §9.4 | yes, at its open head | yes | Deploy(c), which holds at every scale; the deployment class |
| 11.1 | ArithmeticTensorProductFormulaPartVI §3.8 | yes, at its open head | yes | (d) sound moves with the bound factor·potential + C·Σκ + C·(tax + 1)·#positions; (e) strategies with factors 1 and 1/4, #D_0 ≥ 6; (f) the strategy class at n > 0 |
| 11.2 | ArithmeticTensorProductFormulaPartIV §1.2(i) | yes, at its open head | yes | Large_k as four nested eventualities; (i) conjunction and monotonicity |
| 11.2 | ArithmeticTensorProductFormulaPartIV §9.4 | yes, at its open head | yes | Deploy(c), which holds at every scale; the deployment class |
| 11.2 | ArithmeticTensorProductFormulaPartV 6.1 (bare, no sign) | no: no README of that roadmap on main, in an open pull request or in the merge order | not checkable | R01 |
| 11.2 | ArithmeticTensorProductFormulaPartVI §6.1 | yes, at its open head | yes | 𝒞-meshes: connected involutions with the centre property at 3 |
| 11.2 | ArithmeticTensorProductFormulaPartVI §7.1 | yes, at its open head | yes | (M_𝒞) and (M) = (M_𝒞) at 𝒞_ℚ, max(2, d)^r points; its Remark leaves the conclusion to this roadmap |
| 11.2 | ArithmeticTensorProductFormulaPartVI §7.4 | yes, at its open head | yes | (iv′) under (M) every cost has a strategy for 𝒞_ℚ |

## Checks run

    depcheck: 86 roadmaps, 345 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at 20ddbb3); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
    sections: 0 finding(s) against ee062190c0e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither names ArithmeticTensorProductFormulaPartV: the bare id of R01 is outside what they test.

## Headline theorems and `Suggested.lean`

Headlines, from the README's Summary: composition of runs and advances (1.4); one step of a strategy (8.5); the press at one scale (9.3 and 10.5); the feedback class in the library's form and under meshes (11.1 and 11.2). None is statable at the pins: each needs a scale and its objects (pages, scratches, processors, dictionaries, jobs, gate counts, closeness), and neither pinned library has a scale, a prepared network, a fabric or a dual-test price (searched in the pinned Tau Ceti and Mathlib by object). The module docstring names each headline with what it lacks, and the file declares nothing: no stand-in, no padding, no sorry'd data, no `set_option`. The table of elaborated signatures is empty because there is no declaration to elaborate.

The added unit's declarations (six definitions with real bodies and four theorems with `sorry`) are whole declarations with fully qualified names, for the end of the supplier's `Suggested.lean`; no `variable`, `open` or other command. `eval`, `cost` and `bind` follow the pinned `TauCeti.CompTree` in shape, and `eval_bind`, `cost_bind` are its two grafting laws at a general variable type, which the supplier's file does not have.

## Verified sound

- Read in full: the README (1037 lines, 45 numbered sections, 12 layers), `Suggested.lean` (0 declarations), the added unit and its 10 declarations, `additions.json`, `sources.toml`, the filed text, and the two earlier repair reports.
- Adversarial pass: 23 rows above, every one with computed values; the 32 Checks of the README and the 3 of the added unit recomputed, none false, none vacuous.
- Library locators: 30 files of the library opened at the commit the README names (Stage, Run, Keys, Tape, Tree, Scan, Check, Validator, Format, Stock, Digit, Auction, Protocol, Step, Tune, Iteration, Compressed, Finale, Technique, FeedbackAPI, Result and others). The eleven clauses of soundness, Advance, Run, `Run.trans` (l > 0 and n + l ≤ p), `Reserved`, `dedicate`, `Read` and its rules, `card_hull`, `processor`, `scan`, `Validator.build` (q/p^300, p^32, p^400, p^128), `Format`, `Turn`, `Protocol`, `Valid`, `far`, `risk`, `cut`, `step` (target ≤ x ≤ E·p, r·x + x/r⁶ ≤ y, n + 3 ≤ p), `Tuned`, `Armed`, `armed`, the iteration (`first`, `advance`, `cycle`, `finish`), `Compressed`, `tasks`, `feedback` and the instance of the feedback class agree with the README, constants included.
- Manuscript locators: all 12 of ATG (Sections 9.1, 9.2, 10.1, 10.6, 10.7, 15.3, 15.4, Lemmas 9.2, 10.1, 11.1, display (15.2), with their printed pages) and both of OAI26 (Theorem 13.1, p. 63; Lemma 13.3, pp. 68–69) found where the README puts them.
- Sibling citations: 125 of 126 needs-line citations resolve and state what is used (table above); the one that does not is R01. Pinned names: the twelve Mathlib names and the nine Tau Ceti names of the contracts exist at the pins.
- Ownership: no open roadmap or roadmap on main states query trees, valued decision trees, protocols with reserved slots, or the press's objects (search by object over the open heads and main: no match for valued decision trees or query trees). The added unit is not in the pinned Tau Ceti, whose `DecisionTree` has variables `Fin n` and Boolean outputs and whose `CompTree` runs on orders only.
- Policy: no pull-request number, machine path, `lemma` or `set_option` in the README, the Lean file or the added unit; every target has a locator.
Filed text: 12 sections compared; departures: none

- Sections 1–12 of the filed text (board issue 40869) are carried in Layers 1–12 with their statuses; filed §9(i), (ii), (iii) are 9.4, 9.5 and 9.2, with the per-scale forms 9.3 and 10.5 added beside them; the filed addition to DecisionTreeComplexity §1.1 is the new unit §1.5 at the end of that layer; the filed citations of Parts IV and VI follow those roadmaps' own tables of old labels. The filed parenthesis on the status of Part IX's statement on flats ("proved in the collection's Lean development; T2 there") is not repeated in 11.3; the statement is cited to its owner, which carries the status.

## Not verifiable

- That the added declarations elaborate when appended to the supplier's file: I ran no Lean, as instructed. Read against the supplier's file, they sit after its namespace closes and inside its `noncomputable section`, with `open Finset` in force; nothing in them depends on either.
- The contents of ArithmeticTensorProductFormulaPartV and ArithmeticTensorProductFormulaPartIX at the section numbers the README gives (C01, R01): no text of either was available to me.
- The library files cited "by statement" that I did not open (among them Seed, Start's proof, Cashier, Builder, Cache, Branch, Survey, Design, Exchange, Transfer, Cell, Package, Meter, Order): the T2 routes of 3.5, 4.3, 5.1, 7.5, 8.2, 8.3, 10.2 and 10.3 rest on them, with the status the filed text gives.
- Ownership against the board's other packages: read from the index of names only.

## Questions for the author

- 11.3 says that, by ArithmeticTensorProductFormulaPartV §§1.3(vi) and 2.3(e), the class of the wire pseudometrics of prices excludes the n-cube exactly when ℝ^n has no flat over ℚ. ArithmeticTensorProductFormulaPartVI §7.4 (its Remark) says the same of what Part V "is to" show. I could not open Part V; is the equivalence stated there for every n ≥ 1, or from some n on?

## Source issues

- none

Source independence: 12 passages compared with 3 sources (the docstrings of Stage, Keys, Tune, Protocol, Compressed, Step, Format and Technique in OAI26lib beside the Conventions, 1.2, 1.3, 7.2, 9.1 and 9.2; ATG Lemma 10.1, Section 9.1 and display (15.2) beside 12.1 and 12.2; OAI26 Lemma 13.3 beside 12.1), none shared beyond formulas and glosses of under a dozen words; largest share OAI26lib, 42 of 44 locator lines; contents compared with OAI26lib: a folder of modules with no printed order, which the layers group by subject along its import order; with ATG (Sections 9–15): no mapping; independent.

Research link: the feedback class is this family's counterpart of the compression lemma of OpenAI, *Arithmetic tensor geometry* (2026), Lemma 10.1, and one of the four classes of that collection's induction on the dimension giving flats over ℚ, which its formal proofs on elliptic L-functions and Tate–Shafarevich groups use; README Summary and Layer 12, ATG Lemma 10.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for 1.4, 8.5, 10.4 and 11.1, declarations of the OpenAI library opened here; 9.3, 10.5, 9.5 and 11.2 are steps of those proofs restated. Field: mathematics. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: rests on DecisionTreeComplexity (main).

## For the human reviewers

- Licence: the README restates definitions and statements of an Apache-2.0 Lean library (openai/math, `lean/LICENSE`) in prose; the added unit's `eval`, `cost`, `bind` and two grafting laws have the shape of that library's `Press/Tree.lean` and of the pinned `TauCeti.CompTree`.
- Order: this package cites Parts V and IX of its family, which are board designs under review with no pull request; after R01 only prose names them (C01). Whether the port waits for them is yours.
- The forms under meshes (9.5, 11.2) are not library declarations; the README says so, and that their hypothesis (M) is not shown to hold.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "906c8efddab6b4930d407583df600fb9685f014b", "job": "RT-ArithmeticTensorProductFormulaPartVII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
