<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42516#issuecomment-7974232416 -->
Review (claude) of 9ba832f

Verdict: accepted

**Source independence:** 16 passages compared with 4 sources (the module and declaration docstrings of Machine.lean, Plant.lean, Compile.lean, Dispatch.lean, Close.lean, ReductionAPI.lean and System.lean; ATG Definition 5.1, Theorem 5.8, Corollary 5.9, Corollary 8.5, Sections 9 and 15.4; OAI26RHE Theorems 3.5 and 3.27; ACT Theorem A.1), none copied; longest shared runs 6 words, in attributed reports of what Section 15.4 of ATG says; largest share OAI26lib, 22 of 26 locator lines; contents compared with ATG (its parts and sections) and with the folders of OAI26lib, which have no order of chapters: independent.

**Research link:** Layers 1–2 close the induction on the dimension of a flat of OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8; Layer 3 is the counterpart of Theorem 3.5 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Both are unrefereed preprints; rests on the README and those texts.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the OpenAI collection's library (openai/math at 25d68c0, files opened; manuscripts unrefereed) carries 1.5, 2.2(c), 3.1, 4.4, 5.4 and 7.2. Field: mathematics. Authors: OpenAI, no match with the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the three findings of the first round are repaired, and neither the adversarial pass on the changed passages nor the rereading of the fifteen sampled sections against the library files and the manuscripts found a false or unsupported statement. The compilation statement 1.3(ii) now carries the two bounds of the library's lemma, the Conventions plan the first statement of 3.1 in the Lean file, and every citation of Parts IV–VIII is signed. Two small corrections, for the package stage, and no format note; none blocking. Five citations (of Parts V, VII and VIII, which are designs on the board) cannot yet be read by the section check; that is a question of sequencing, in the last section.

## Repairs of the first round

| finding | state | the repaired passage |
| --- | --- | --- |
| F01 (1.3(ii) false for a large guess set) | repaired | 1.3(ii): "Γ a finite set with \|Γ\| ≤ E/H·s^360, R a finite set with \|R\| ≤ E/H·s^360 and pin an injection of the exterior pairs … into R × slices"; 1.4, step 5: "whose bounds hold here: the guesses on a lane … and the rows R …, each number at most E/H·s^360". This is the library's lemma compile (OAI26lib HeckeWeil/Flats/Diag/Compile.lean: `Nat.card R ≤ budget c`, `Nat.card G ≤ budget c`, `c.Outer ↪ R × c.Slice`, `budget c = E/H·s^360`), and test_graph in Dispatch.lean discharges both bounds. |
| F02 (3.1 said not statable) | repaired | Conventions, "Formal statements": "The roadmap's Lean file states the first statement of 3.1, for every E with dim E ≥ 1 … The first statement of 3.1 names no dual-test price, and ArithmeticTensorProductFormulaPartIII states its case dim E ≤ 2 on those carriers in its Lean file". Checked against that file at the head of its open pull request: `exists_isExactPrice_isThermalFamily_of_finrank_le_two`, with `1 ≤ finrank` and `finrank ≤ 2`. |
| F03 (unsigned citations of Parts IV–VIII) | repaired | Every `*Needs:*` line and Dependencies paragraph now reads `ArithmeticTensorProductFormulaPartIV §6.4` and the like; no unsigned citation of another roadmap remains on those lines (searched). The section check now reads Parts IV and VI at the heads of their open pull requests and resolves all 35 of their citations. |
| C01 (start variables carry rules) | repaired | 1.3: "with a subset V₀ of *start variables*, assigns to each v ∈ V ∖ V₀ … and to the start variables no rule". |
| C02 (placement by lanes) | repaired | 1.1: "fix a bijection stripe from the ticks … to batches × lanes … the control bits lie on lane 0, and the bits of the setting and addresses of tick t on the lane of stripe(t)"; this is stripe, firstCol, layout and location of Machine.lean. |
| C03 (number of strips) | repaired | 1.2: "\|Strips\| = (P/q/T)·(n_ex·q/H) … so that \|Strips\|·H = E − E/r^1000"; this is the lemma length_bound of Plant.lean (cover, outer, total). |
| C04 (id of the section added to ArithmeticTensorPrices) | partly repaired | The contract and the Scope now say "after §§8.6 and 8.7, which ArithmeticTensorProductFormula adds there". The id still depends on an order of merging; see C02 below. |
| C05 (Parts IV–VIII and X in the present tense) | repaired | "The family is planned in ten parts"; "the family's planned Parts IV–VIII"; "which this roadmap does not treat and which the family plans in ArithmeticTensorProductFormulaPartX". |
| N01, N02, N03 | repaired | The process sentences are gone (the read-extents of the Status lines are filed statuses and stay); "Clause labels" names no unopenable text; 8.4 on Definition 3.22 is reworded. |

The repaired pattern of F01 (a count over guesses compiled into a network of bounded size) occurs nowhere else in the design; that of F03 (an unsigned id after a roadmap's name on a `*Needs:*` line) occurs nowhere else; that of F02 recurs once, mildly, as C01.

## C01 — The Conventions list the statements of the Lean file without the strip theorem, the fourth headline, and give no reason for leaving it out

A package written from the sentence "The roadmap's Lean file states the first statement of 3.1 …, 4.1, 4.4 and … 5.3" would lack a headline of the Summary: that every law on Site at a nonarchimedean tariff is good (5.4(e)(i)). The sentence gives reasons for 2.2, 2.3, 1.5 and 2.1 only. The carriers of 5.4(e)(i) are laws, the translation of a view and the strip inequality for the total volume of a law; 4.4 already needs laws and exact laws (its maps L ↦ L↓ and L ↦ L↑), and 5.3 already needs full generators, confinement, tilings, total volumes and the unit. So nothing more is restated for 5.4(e)(i) than for the two statements the sentence does list. Nothing false is asserted, which is why this is no finding at the design stage. In "Formal statements" add 5.4(e)(i) to the list, or say which carrier it lacks; I did not elaborate (this lane does not).

## C02 — The section added to ArithmeticTensorPrices is §8.8 only if ArithmeticTensorProductFormula merges first, and the `*Needs:*` line of 5.3 cites it as a layer with a remark

On main, Layer 8 of ArithmeticTensorPrices ends at §8.5 and its README names no 8.6, 8.7 or 8.8; §§8.6 and 8.7 exist only at the head of the open pull request of ArithmeticTensorProductFormula (its 2.5 and 7.4 cite them). An addition takes the next free id of its layer on main, so if this package is written before that pull request merges, the unit is §8.6 and every "§8.8" of the README (the route of 5.3, the Dependencies of Layer 5, the Scope, the contract) follows it. The `*Needs:*` line of 5.3 meanwhile reads "ArithmeticTensorPrices Layer 8 (its section on Hölder's inequality for soft maxima, which this roadmap adds)": a whole layer and a parenthesis, where one section is meant. Both are settled together when the package writes the addition: cite the id the unit then carries, on the `*Needs:*` line as elsewhere.

## Questions for the author

- none

## Supplier citations

"main" is the roadmap repository's main branch; "open" the head of the roadmap's open pull request; "board" the design on the board, read at its head (Part V at 749584b, Part VII at f1821f1, Part VIII at 739bb55).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2, 1.3, 1.5 | ArithmeticTensorProductFormulaPartIV §1.1 | open | yes | scales, every derived value a power of two, exact divisions |
| 1.5, 2.1, 2.2 | ArithmeticTensorProductFormulaPartIV §1.2 | open | yes | (i) conjunction; (ii) a scale for k ≥ 1; no scale of dimension 0 |
| 1.5 | ArithmeticTensorProductFormulaPartIV §2.1 | open | yes | (i), (ii), (iii), (v) with strict inequality, (vii) |
| 1.1, 1.3 | ArithmeticTensorProductFormulaPartIV §3.1 | open | yes | encodings, Gates |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.2 | open | yes | sign sums with guesses |
| 1.1, 1.4 | ArithmeticTensorProductFormulaPartIV §3.3 | open | yes | cost rules (1)–(11) |
| 1.4 | ArithmeticTensorProductFormulaPartIV §4.2 | open | yes | stable sorting, batched lookup |
| 1.5 | ArithmeticTensorProductFormulaPartIV §5.1 | open | yes | (pull), (mix) with 8·k·r·⌈log₂\|I\|⌉, (i) |
| 1.1, 1.2 | ArithmeticTensorProductFormulaPartIV §6.1 | open | yes | n_pg = 2k·(P/q/T), n_ex = T² − T²/r^1000, n_sc = T²/r^2000, n_set = P/J^8, slots, fetch |
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.2 | open | yes | exponents in ℤ(r³·E); plans with b ≤ E/J^6 and Gates(p_cmd, E/J^6) |
| 1.2, 1.3, 1.4 | ArithmeticTensorProductFormulaPartIV §6.3 | open | yes | n ≤ E·s^400/H rows, pin, exterior bit, coeff_g, j ∈ ℤ(E·s^400) |
| 1.5 | ArithmeticTensorProductFormulaPartIV §6.4 | open | yes | Feedback at precision 10·r·E |
| 1.2, 1.4 | ArithmeticTensorProductFormulaPartIV §7.1 | open | yes | partitions exist; fast functions with exponents in ℤ(E·s^300) |
| 1.2, 1.5 | ArithmeticTensorProductFormulaPartIV §7.2 | open | yes | socket and rail views, ret |
| 1.5 | ArithmeticTensorProductFormulaPartIV §§7.3, 7.4 | open | yes | Speed (r⁵·E, 2^(E·s^400), 2k·E − E/r^100); Trip (n ≤ E ≤ n + E/r^900, r·E, 2^(E·s^500), 2k·E − E/r^500) |
| 1.5, 2.1, 2.2 | ArithmeticTensorProductFormulaPartIV §8.1 | open | yes | (F) for k ≥ 1; (S), (D), (B) for k ≥ 2 |
| 2.2 | ArithmeticTensorProductFormulaPartIV §§9.4, 10.4 | open | yes | Deploy at every scale; the stamp class holds |
| 2.2 | ArithmeticTensorProductFormulaPartV §§6.4, 7.3, 10.1 | board | yes | (e) meshes where no flat on ℝ^k; (iii) frames where no flat on ℝ^(k+1); no trip at any scale given (F_k) |
| 2.2 | ArithmeticTensorProductFormulaPartVI §§3.8, 7.4 | open | yes | (f) the strategy class; (iv′) its conclusion under meshes; the Remark of its 7.1 |
| 2.2 | ArithmeticTensorProductFormulaPartVII §11.1 | board | yes | (i) the feedback class given the strategy, stamp and deployment classes |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §14.2 | board | yes | (c) the speed class given the box class 8.2(c); 10.2(b), 6.3(d), 7.5(e) exist |
| 1.1 | BooleanCircuitsAndBitArithmetic §3.2 | open | yes | sums over solutions are sums over inputs |
| 1.3 | BooleanCircuitsAndBitArithmetic §§1.5, 3.1 | open | yes | derivations, constant signals free; the unique solution |
| 1.4 | BooleanCircuitsAndBitArithmetic §§8.3, 8.4, 10.1 | open | yes | bitonic merge and sorting network, batched lookup |
| 2.1, 2.2, 2.3 | ArithmeticTensorProductFormulaPartIII §2.1 | open | yes | flats, (F_E), (i) pull-back along distance-preserving maps |
| 2.2 | ArithmeticTensorProductFormulaPartIII §§7.2, 14.1 | open | yes | (b) an anchor given (F_E); thermal families from an anchor |
| 3.1, 5.2, 6.2, 7.1, 7.2 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.2, 1.3 | open | yes | the three families, density at infinity; (c); (d) with clause 6; (e) |
| 3.1 | ArithmeticTensorProductFormulaPartIII §§15.1, 15.2 | open | yes | (a) for every K and dim E ≥ 1 given (F_E); (c) dimension by dimension |
| 8.2, 8.3 | ArithmeticTensorProductFormulaPartIII §§1.3, 16.1, 16.2 | open | yes | the two comparisons, given a flat |
| 2.2, 2.3 | ArithmeticTensorPricesPartII §8.4 | open | yes | (c) compactness for every D : S × S → ℝ on any S, change of field with equal values at σ(x); (d) |
| 4.1 | ArithmeticTensorPricesPartII §§1.1, 1.2, 1.3 | open | yes | head unchanged since the first round |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.4 | open | yes | "The inputs at m" |
| 2.3 | PlanarPricesInPositiveCharacteristic §1.2 | open | yes | pull-backs along any map of sets of sites, wire pseudometric c·d_q(g(a), g(b)) |
| 4.1, 6.2, 7.3 | ArithmeticTensorProductFormula §1.3 | open | yes | laws of the width |
| 4.2, 4.3, 5.2, 8.2 | ArithmeticTensorProductFormula §§2.1–2.4 | open | yes | tariffs, "full", cold tariff; layouts; laws; the dictionary (d) |
| 4.2–7.1 | ArithmeticTensorProductFormula §§3.2, 3.3 | open | yes | scores, scored prices |
| 4.3–8.2 | ArithmeticTensorProductFormula §§4.1–4.6 | open | yes, at full tariffs | 4.4(h) has convexity in the score, and joint convexity and translation at nonarchimedean tariffs; its layer assumes C full, as 5.1 says |
| 4.2–7.1 | ArithmeticTensorProductFormula §§5.1–5.4 | open | yes | laws, tilings, the unit, good laws; "planned for a later part" of the strip theorem |
| 5.3, 6.2, 7.3 | ArithmeticTensorProductFormula §6.2 | open | yes | rules of comparison |
| 4.4–7.3 | ArithmeticTensorProductFormula §§7.1–7.5 | open | yes, at full tariffs | (a)–(c); 7.3(j) the collapse |
| 7.3 | ArithmeticTensorProductFormula §§8.1, 8.2 | open | yes | fee rules |
| 4.1, 4.3, 5.3 | ArithmeticTensorPrices §8.1 | main | yes | soft maxima in bits; no Hölder inequality |
| 4.1 | ArithmeticTensorPrices §§8.4, 9.1, 9.2 | main | yes | local prices; one site; the moving leg |
| 6.2 | ArithmeticTensorPrices §2.2 | main | yes | weights above a place of ℚ |
| 5.3 | ArithmeticTensorPrices Layer 8 (the planned section) | not yet | — | this roadmap's own addition; C02 |
| 5.3 | OnlineConvexOptimization §3.2 | main | yes | unchanged since the first round |
| 6.2 | LargeDeviations §6.1 | main | yes | unchanged since the first round |
| 6.2 | BooleanFunctionAnalysis §1.1 | main | yes | unchanged since the first round |

No `*Needs:*` line or Dependencies paragraph of Parts IV–VIII cites this roadmap; they name it in prose and in Status lines only, so the new edges close no cycle.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 placement | bits per tick; rows per lane; positions of the grid | P/J⁸ + (2k·P/q)(2dT + 1) per tick; times T/H: E/(H·J⁸) + 2k(2dT + 1)·p²⁰·E/(H·J¹⁰) < E/(H·J⁵) ≤ rows E/(H·J⁴); display + b + gates < E/J⁵ + E/J⁶ + E/J⁵ < E/J⁴ | holds | none |
| 1.1 loading | b = 0 with no command; b = 1 with one | M = 0; M = w′(m), and 2 for w′ ≡ 1 without the flag | holds | none |
| 1.2 count | bits of one tip; divisibility of n_ex·q by H | (P/q/T)·n_ex·q = (P/T)(T² − T²/r^1000) = E − E/r^1000; 2-adic order 2dT − 1000R + dH − 20dp ≥ dH | holds | none |
| 1.2(i) | chips against E/r^900 | \|Chip\|·H ≲ (E/J⁴)(4h + 4) ≤ E/J³ ≤ E/r^900 − E/r^1000, as h < J | holds | none |
| 1.3(i) | no step; b(v, l) = ¬b(v, l); b(v, l) = b(v, l + δ), δ of order 2 | one assignment; none; two on each orbit | holds | none |
| 1.3(ii) | φ ≡ 1 with \|Γ\| > 6·E·s^400/H; Γ = ∅; rows | 2^(H·\|Γ\|) > 2^(6·E·s^400) ≥ \|coeff_g\| without the bound; one family for Γ = ∅; 3·(2 + \|R\| + dH + width(j) + \|Γ\| + E/H·s^360) ≤ 9·E/H·s^360 + small ≤ E·s^400/H | true with the bounds | none |
| 1.3(ii) pin | least \|R\| | n_pg·n_ex ≈ 2k·E/q pairs into R × (H/q) slices: \|R\| ≥ 2k·E/H, below E/H·s^360 | bounds satisfiable | none |
| 1.4 | f with no instruction; range of j | ω_f = 0, g = ε_υ; \|e_m\| + \|e\| ≤ r³·E + E·s^300 ≤ E·s^400 | holds | none |
| 1.5 precisions | shift, sum, transitivity | r²E + r³E ≤ r⁵E; summands ≤ 2^(E/J⁶ + 2k·E/r^2000) ≤ 2^(E/r^1000), 10rE + E/r^1000 ≤ r²E; rE < 10rE | holds | none |
| 1.5 bound and payment | (vii); (mix) at radius 1 | E/r^1000 + r³E + E·s^400 ≤ E·s^500; E/r^500 + 8k·E/r^1000 ≤ E/r^100; direct payment 2k·n ≥ 2k·E − 2k·E/r^900 > 2k·E − E/r^500 | holds | none |
| 2.1(a′), (a) | k = 0; k = 1; the library's step | Large_0(false) holds, no scale; four eventualities meet for k ≥ 1; step uses (F) at k ≥ 1 and the others at k ≥ 2 | holds | none |
| 2.2(b), (c) | k = 0, 1; x ↦ (2x₁, 0) | zero price; 3·log₂ q between 0 and 3; 2·\|a − b\|, no flat | holds | none |
| 2.3 | V the first axis of ℝ², a = 0, b = (3, 4); F = {0} without the bound; E = 0 | 3 ≤ 5; d_p((0, 0), (0, 1)) = c unbounded; the zero price | holds; bound needed | none |
| 3.1 | ℚ(√2), ℚ(i), d = 1; dim E = 0 | completions dense for every K; ℂ-family dense iff totally complex; dim 0 excluded | holds | none |
| 4.1 | T = diag(1, 3), \|·\|₃, distance 1; 3·T | quotient log₂(1 + 3^(−1/a)): 0.017702, 0.415037, 0.992103 at a = 1/4, 1, 100; limits 0 and 1; F(3T) = F(T) − log₂ 3, F⁺ unchanged | holds | none |
| 4.2 | ‖x‖ > 1; trivial norm | x̄ = 0, excluded by ‖T_x‖ ≤ 1; P(L·a, T)/a = P(L, T) for exact P | holds | none |
| 4.4 | scalar c; tariff \|·\|₂ on (ℚ, \|·\|₃) | λ·ln\|c\| ≤ 0 iff \|c\| ≤ 1; rate of 3 is 0 while 3̄ = 0 | holds; hypotheses needed | none |
| 5.2(b)(i) | A a scalar; ‖A‖_C against ‖A‖_op | equality; at a nonarchimedean tariff both are max\|a_ij\| | holds | none |
| 5.3 | G = [[1, 0], [1, 1]], H = diag(2, 3) | left 0 + 0 + ln 6 + ln 2 = ln 12; rows (2,0,0,0), (0,3,0,0), (2,0,2,0) of volume 12; the regrouping \|B\|·t(g) + \|D\|·t(g_I) = \|B ⊔ D\|·t(g_I) + \|B\|·(t(g) − t(g_I)) | holds | none |
| 5.4 | r = 1, s = {(1, 0)}; the factors exchanged | unit = 1 + 3·0; the library's strip_left asks a full tariff, good_of_nonarch none | holds | C01 |
| 6.1 | support of a regular probability; f ≤ h on the support | full measure, so nonempty and h − f ≥ 0 a.e. | holds | none |
| 6.2 | d = t = 1; the general coupon; ℚ(i); w ≡ 0 | 0.111572 ≤ 0.346574; (d/2)·ln(1 + e^(−2z)) ≤ (d/2)(ln 2 − z + z²/2) with z = t·ln 2/d, and (ln 2)²/4 ≤ (ln 2)/2; t/2 − t + t²/d; quotient 0 | holds | none |
| 7.1 | scalar at a finite place; the library's structure field by field | t·ln\|c\|_v ≤ 0 iff \|c\|_v ≤ 1; good, two clauses at finite places, one at infinite places, pf, realized | holds | none |
| 7.2, 7.3 | wire_0 at an infinite place; E = Site; the nine classes | 0 − 0 ≤ 0; dim 3 ≥ 2; target, system, width, score, comparison, volume, strip, reduction, fee | holds | none |
| 8.1, 8.3 | each locator at its page | Definition 5.1 p. 12; Proposition 5.7 p. 15; Theorem 5.8 and Corollary 5.9 p. 16; Corollary 8.5 p. 33; Section 9 p. 34; Section 15.4 p. 73; ACT Theorem A.1 p. 6; OAI26RHE Theorem 3.27 p. 125 | hold | none |
| planned §8.8 | c = c′ = (0, 0); c = (1, 0), c′ = (0, 1); w = 0; c ≡ −∞; the last clause | 2 = 2; 3 < 3.169925; max(c + c′) ≤ max c + soft_(w′)(c′); −∞ = −∞; Σ 2^(c′_i/w′) = 1 and equality | holds | C02 |

## Verified sound

- Principles: no route-specific shortcut (2.1(a′), 2.3, 4.1, 4.4(iii) and 5.1 are the general forms), no algorithm, no copied passage, one direction of supply, no gap left to a supplier: the three statements that belong beside sections of roadmaps still in pull requests are sections of this roadmap (1.3, 4.1, 5.1), and the one that belongs to a roadmap on main is written out as an addition.
- Sampled sections against the texts, each file opened at commit 25d68c0: 1.1 (Machine.lean: rows, stripe, firstCol, layout, location, machine, load_plan with E/J⁵ gates); 1.2 (Plant.lean: zones, Strip, Chip, tracks, length, length_bound, rail_card, rails, software, plant, rails_plant, software_plant, plant_local); 1.3 (Compile.lean: Scene, Feed, budget, compile); 1.4 (Dispatch.lean: Guesses, broadcast, echo, echoAll, dispatch, dispatch_cost, dispatch_sum, test_graph); 1.5 (Close.lean, whole: echo_plant, rail_radius, reads, samples, observe_price, observe_bound, observe_two, diagonal, diagonalAPI); 2.1 (Induction.lean: step, inductionAPI; Goal.lean: the three classes); 2.2(c) (Flats/Proof.lean: api; Spec.lean: API); 2.3 (own route, against ArithmeticTensorPricesPartII §8.4(c), PlanarPricesInPositiveCharacteristic §1.2 and six Mathlib declarations); 4.1 (own route, recomputed); 4.2 (ReductionAPI.lean: red, red_eq, Lower, Upper, ReductionAPI); 5.4 (Strip.lean: mean_bound, Law.good_of_backing, the StripAPI instance); 6.2 (Bridge/PF.lean: pf, term by term); 7.1 (System.lean: Admissible, MatchesMeasure, System); 7.2 and 7.3 (T/Proof.lean: make, systems, api; API.lean; Arithmetic.lean); 8.1 and 8.3 (the manuscripts at the pages in the table).
- Library names at the pins, each opened: `Submodule.starProjection_norm_le` and `Submodule.HasOrthogonalProjection.ofCompleteSpace` (Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean), `FiniteDimensional.completeSpace` (Mathlib/Topology/Algebra/Module/FiniteDimension.lean), `IsCompact.inter_iInter_nonempty` (Mathlib/Topology/Compactness/Compact.lean), `riesz_extension` (Mathlib/Analysis/Convex/Cone/Extension.lean), `Real.cosh_le_exp_half_sq` (Mathlib/Analysis/SpecialFunctions/Trigonometric/Series.lean), `Real.inner_le_Lp_mul_Lq_of_nonneg` and `Real.young_inequality_eq_iff_of_nonneg` (Mathlib/Analysis/MeanInequalities.lean), `ConvexOn.monotoneOn_slope_gt` (Mathlib/Analysis/Convex/Deriv.lean), `MeasureTheory.Measure.support_mem_ae_of_regular` (Mathlib/MeasureTheory/Measure/Support.lean), `Rat.castHom` (Mathlib/Data/Rat/Cast/CharZero.lean), `NormedField.valuation` (Mathlib/Topology/Algebra/Valued/NormedValued.lean), `IsLocalRing.ResidueField` (Mathlib/RingTheory/LocalRing/ResidueField/Defs.lean); `TauCeti.softMaximum` (TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean), `TauCeti.GlobalNumberFields.Place` (TauCeti/NumberTheory/NumberField/Global/Places/Basic.lean).
- Duplication, by object: no Lean file of a roadmap on main or at an open head declares a dual-test price (searched all of them), and none states a strip inequality, a backing, an upper reduction or lane derivations; ArithmeticTensorProductFormula §5.4 leaves the strip theorem "for a later part" and names this roadmap for it in its consumers. No other open pull request adds a §8.8 to ArithmeticTensorPrices.

Overlap check: read ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormula and ArithmeticTensorProductFormulaPartVI (open) and ArithmeticTensorPrices (main); scales, Feedback, Speed, Trip and the four classes as statements: ArithmeticTensorProductFormulaPartIV, cited, their proof for (D) here; flats and thermal families: ArithmeticTensorProductFormulaPartIII, cited; the strategy class: ArithmeticTensorProductFormulaPartVI, cited; good laws and volume rules at full tariffs: ArithmeticTensorProductFormula, cited; soft maxima: ArithmeticTensorPrices, cited, with one planned section; nothing owned twice.

- Completeness: every section has a `*Needs:*` line and a status; every theorem its hypotheses and a locator (2.3 says it has none in the library and gives a complete route); every Check I evaluated is true and tests something; no layer is named after a source's chapter, and the order is forced by 1 → 2 → 3, 4 → 5, {3, 5, 6} → 7, 8 last.
- Headline theorems (a design; no Lean file yet): the diagonal step 1.5, flats 2.2(c) and 2.3, the arithmetic statements 3.1, the strip theorem 5.4(d)–(e). Planned in the Lean file: 3.1, 4.1, 4.4, 5.3; named as not in the file, with reasons: 1.5, 2.1, 2.2, 2.3; unnamed: 5.4(e)(i) (C01).
- Downstream use: flats over ℚ on every ℝ^k (2.2(c), for the planned Part X), 3 clauses: dual-test price over ℚ → ArithmeticTensorPricesPartII §8.4; ℝ^k → Mathlib `EuclideanSpace`; wire pseudometric = distance → ArithmeticTensorProductFormulaPartIII §2.1, proved from 1.5, the plane (ArithmeticTensorPricesPartII §8.4(d)) and Parts V §10.1, VII §11.1(i) and VIII §14.2(c).
- Downstream use: the arithmetic statement (3.1), 6 clauses: number field → Mathlib; E with dim E ≥ 1 → Mathlib; exact price → ArithmeticTensorProductFormula §2.3; family dense at infinity → ArithmeticTensorProductFormulaPartIII §1.1; thermal family → its §1.3(d); existence → 2.2(c) with its §15.1(a).
- Downstream use: every law at a nonarchimedean tariff is good (5.4(e)(i), used by the collection's Birch and Swinnerton-Dyer development), 4 clauses: tariff → ArithmeticTensorProductFormula §2.1; law on Site → its §5.4(c); good → its §5.4(c); proof → 5.4(d) with 5.2(b)(i), 4.3 and its §4.4(h).

Source independence: 16 passages compared with 4 sources (the module and declaration docstrings of Machine.lean, Plant.lean, Compile.lean, Dispatch.lean, Close.lean, ReductionAPI.lean and System.lean; ATG Definition 5.1, Theorem 5.8, Corollary 5.9, Corollary 8.5, Sections 9 and 15.4; OAI26RHE Theorems 3.5 and 3.27; ACT Theorem A.1), none copied; longest shared runs 6 words, in attributed reports of what Section 15.4 of ATG says; largest share OAI26lib, 22 of 26 locator lines; contents compared with ATG (its parts and sections) and with the folders of OAI26lib, which have no order of chapters: independent.

Research link: Layers 1–2 close the induction on the dimension of a flat of OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8; Layer 3 is the counterpart of Theorem 3.5 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Both are unrefereed preprints; rests on the README and those texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the OpenAI collection's library (openai/math at 25d68c0, files opened; manuscripts unrefereed) carries 1.5, 2.2(c), 3.1, 4.4, 5.4 and 7.2. Field: mathematics. Authors: OpenAI, no match with the pull request's author.

Filed text: 8 sections compared; departures: none. One row is `corrected: F01` of the first round, checked against that finding: the filed text of board issue 40875, section 1, route step 2, has "a compilation of such a circuit into a prepared network with the same signed count", and 1.3(ii) states it with the guess set and the exterior rows bounded by E/H·s^360, as the library's lemma has them. The addition filed beside ArithmeticTensorPrices §8.1 (section 5) is carried at the end of that roadmap's Layer 8, where an addition goes; its inequality is stated for w, w′ ≥ 0, the filed case w, w′ > 0 included, and the filed case of equality unchanged.

Checks of direction and of sections, on the design as it is:

```text
candidate: ArithmeticTensorProductFormulaPartIX is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
note: supplier ArithmeticTensorProductFormulaPartIV of ArithmeticTensorProductFormulaPartIX is not in the merge order; it must be inserted before ArithmeticTensorProductFormulaPartIX
note: supplier ArithmeticTensorProductFormulaPartVI of ArithmeticTensorProductFormulaPartIX is not in the merge order; it must be inserted before ArithmeticTensorProductFormulaPartIX
depcheck: 85 roadmaps, 344 edges, 0 problem(s)
```

```text
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartIX/README.md:215: ArithmeticTensorProductFormulaPartV §10.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartIX/README.md:215: ArithmeticTensorProductFormulaPartV §6.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartIX/README.md:215: ArithmeticTensorProductFormulaPartV §7.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartIX/README.md:215: ArithmeticTensorProductFormulaPartVII §11.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartIX/README.md:215: ArithmeticTensorProductFormulaPartVIII §14.2: no roadmap has that name
sections: 5 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line. The five UNRESOLVED lines, all on the `*Needs:*` line of 2.2, are no defect of the text: Parts V, VII and VIII are packages on the board, not yet roadmaps in a pull request, so the reader of the roadmap repository has no file for them. I read each design at its head, and the five sections exist and state what 2.2 uses (table above). The first round asked for these citations to be written so that the check sees them; no edit of this README clears the lines, and they clear when those parts enter the roadmap repository, as the 35 lines of Parts IV and VI did between the two rounds. The direction check does not yet see the three edges either, so it places this roadmap after Part VI; its place is after Part VIII.

## Not verifiable

- Elaboration: this lane does not elaborate, and a design has no Lean file; C01 rests on reading the definitions.
- Parts V, VII and VIII were read as designs on the board; their ids can still move before they are ported, and are to be resolved again at the package stage.
- GaussianModelsFromPlanarPrices is neither on main nor in an open pull request, so the third bullet of "Downstream consumers" (E-flats on every real inner product space, with 2.3) was checked only against the Conventions of ArithmeticTensorProductFormulaPartIII, which say that ln 2 times the price system of a flat is such a valuation, through PlanarPricesInPositiveCharacteristic §1.2; that section is stated for every set of sites.
- The proofs beneath the T2 routes that the README says were read by statement only (Trial.lean, Clauses.lean, Net.lean, the files of T/Strip and T/Bridge other than those named) were not read here either.
- The sections the first round verified with computed values and no repair touched (4.3, 5.1, 5.2(b)(ii), 8.2, 8.4) were not reopened at their locators; their Checks were recomputed where the table shows values.

## Source issues

- none

## For the human reviewers

- Sequencing: 2.2(c) rests on Parts V, VII and VIII, which are designs on the board (Part V still under review) and in no merge order; five citations stay unresolved until they are ported. Whether this design is admitted before them is not the author's to settle.
- Scope: 2.3 (flats on every real inner product space, over every field of characteristic 0) is the design's own corollary of 2.2(c); the library has no declaration for it, and its nearest printed form is ATG Corollary 5.9 (p. 16), unrefereed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9ba832ffd8bac975d96dd28d1d098a20ef33c69d", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartIX~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
