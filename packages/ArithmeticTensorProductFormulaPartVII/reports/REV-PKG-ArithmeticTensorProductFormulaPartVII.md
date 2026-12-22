<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43220#issuecomment-7964089683 -->
Review (claude) of 505176d

Verdict: needs_changes

**Source independence:** 21 passages compared with 3 sources (the 15 sampled sections against the library's declarations and docstrings, the docstrings of Stage.lean and Technique.lean, the header comment of Tune.lean, the risk of Auction.lean, ATG Lemma 10.1 and OAI26 Lemma 13.3), none shared beyond names, formulas and constants; largest share OAI26lib, 42 of the 44 Locators lines; contents compared with OAI26lib: it is a folder of files with no table of contents, and the order of the layers is forced by their dependency lines (2.4 needs 1.2; 3.4 needs 1.3; 4.1 needs 3.2; 5.1 needs 4.1; 6.1 needs 5.3; 7.2 needs 6.1; 8.1 needs 7.5; 9.1 needs 8.5; 10.4 needs 9.1; 11.1 needs 10.4): independent. ATG's Sections 9, 10 and 15 are not followed.

**Research link:** 11.1 is the feedback class of the induction on the dimension by which the OpenAI collection obtains flats over ℚ on every ℝ^n, the input of its arithmetic statements toward order ≤ rank for elliptic curves; its manuscript counterpart is ATG (OpenAI, 2026), Lemma 10.1 and Section 15.3, unrefereed. Rests on the README's Summary and Layer 12, and on ATG as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is carried by OAI26lib (openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats/Press, read at commit 25d68c0), which meets the tests of published mathematics, personal mathematics and importance and fit; no refereed source states them. Field: mathematics, combinatorial constructions inside a number-theoretic induction.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of Parts IV, V and VI on the *Needs* lines and in the Dependencies paragraphs carry no section sign, and the section check reads none of them as a supplier citation

   A reader or a scheduler that takes the supplier edges from these lines gets none of the edges to the three suppliers this roadmap stands on, and the clean result of the section check is no evidence that any of them resolves. The form is `ArithmeticTensorProductFormulaPartIV 6.1` (line 44), `ArithmeticTensorProductFormulaPartIV 2.1; ArithmeticTensorProductFormulaPartIV 3.1; …` (line 110), and so on through 35 *Needs* lines and the Dependencies paragraphs of eleven layers; the suppliers that are open pull requests keep their signs (`BooleanCircuitsAndBitArithmetic §4.4`, `ArithmeticTensorPricesPartII §8.4`, `ArithmeticTensorProductFormulaPartIII §2.1`).

   How I know. I ran the section check three times. On the README as it stands it prints no line. On a copy in which only a `§` is put before each of these ids it prints 129 lines `UNRESOLVED … no roadmap has that name`, all for citations of Parts IV, V and VI. On a copy in which one citation alone is changed, line 44 to `ArithmeticTensorProductFormulaPartIV Layer 6 (…)`, it prints 59 such lines, 58 of them for citations of Part IV on lines I had not touched, still in the bare form (lines 66, 110, 139, …). So the bare form is read or dropped according to what else the file says about that roadmap: the same line is a supplier edge in one context and plain text in another. The house style asks for the roadmap's full name and a sign on these lines, for this reason, and the author's own report says that the form departs from it.

   The smallest change: write each of these citations with its sign, `ArithmeticTensorProductFormulaPartIV §6.1`, and a list as `ArithmeticTensorProductFormulaPartIV §§2.1, 3.1, 3.3 and 9.1` (the expanded ranges may stay expanded or go back to `§§1.2–1.4`). The section check then reports each of them as unresolved for as long as Parts IV, V and VI are neither on main nor open pull requests. That report is true: those three texts exist only as board designs (I read them there; the table under Verified sound gives what each cited section states), and it clears when they are submitted. Whether this package waits for them is a decision for the maintainers, recorded at the end; it is not a reason to write the citations in a form that hides them.

2. **F02** (P2) A comparison tree is a decision tree of the added section over the variables (i, j), so the sentence of the scope that denies it is false, and the Tau Ceti declarations that already prove grafting for comparison trees are not cited

   The scope (line 970) ends: "The comparison trees of ComparisonSortingAndSelection query comparisons, not bits, and neither kind of tree is a case of the other." An implementer who believes it writes the grafting laws a second time beside a library that has them, and a reader is told that two developments are unrelated when one contains the other.

   How I know. At the pin, `TauCeti.CompTree n α` (TauCeti/Combinatorics/ComparisonTree/Basic.lean) is a leaf with a value in `α` or a node `node i j l r`; `CompTree.eval` and `CompTree.cost` follow `l` when `x i < x j` and `r` otherwise, the cost adding 1 at each node and 0 at a leaf; `CompTree.bind` replaces each leaf `a` by `f a`; and `CompTree.eval_bind` and `CompTree.cost_bind` state `(t.bind f).eval x = (f (t.eval x)).eval x` and `(t.bind f).cost x = t.cost x + (f (t.eval x)).cost x`. Take V = Fin n × Fin n and send `node i j l r` to the node of the added section that queries (i, j) with t₀ = r and t₁ = l. On the input y(i, j) = [x i < x j] the value and the cost of the image are those of the comparison tree, and grafting corresponds to grafting. So a comparison tree is the case V = Fin n × Fin n of a decision tree with values in α, run on the inputs that come from an order, exactly as the README says of the trees of DecisionTreeComplexity §1.1 that they are the case V = Fin n, α = Bool; and clause (a) of the added section is `CompTree.eval_bind` and `CompTree.cost_bind` with the variables made general. (The converse half of the sentence is true: a tree on bits is not a comparison tree.)

   The smallest change: replace the sentence by one that says this ("A comparison tree of ComparisonSortingAndSelection is such a tree over the pairs (i, j), run on the inputs [item i is smaller than item j]; that roadmap's statements concern those inputs only, and none is restated here"), and add to `### From Tau Ceti` the line for `TauCeti.CompTree` with `CompTree.eval`, `CompTree.cost`, `CompTree.bind`, `CompTree.eval_bind` and `CompTree.cost_bind`, as the case of §1.5(a) that the library has. The added section itself stays: the library's statement is the special case, and (b) and (c) have no counterpart there. Its last bullet would be the natural place for the same comparison, beside the one with the trees of 1.1; that is offered, not required.

**Summary.** The mathematics of the package is sound as far as I could test it: the fifteen sampled sections agree with the library's declarations, every supplier section cited exists and states what is used, and both Lean files elaborate. Changes are needed on two points. The citations of Parts IV, V and VI (more than a hundred) on the *Needs* lines and in the Dependencies paragraphs are written without a section sign, in a form the section check reads as plain text, so none of these supplier edges is tested. And the scope says that comparison trees are not a case of the added decision trees, which is false, with the consequence that the Tau Ceti declarations that already prove the grafting laws for comparison trees are not cited. There are three small corrections and three format notes, none blocking.

## C01 — "The compression property" names two different properties in the family

The heading of 9.1 and the scope (line 956) call Compressed(c) "the compression property"; ArithmeticTensorProductFormulaPartIV §6.4, which this roadmap cites for Feedback(c), is headed "The compression property" and defines Feedback there. A reader who follows the citation from 10.4 finds the name on the other property, and NoPatchRuleByDiagonalization §3.4 uses the same words for a third one. No statement is affected, since every statement writes Compressed or Feedback. Would the heading of 9.1 and the scope say "the property Compressed"?

## C02 — Two *Needs* lines list sections of Part VI that their statements do not use

The *Needs* line of 6.1 (line 472) lists ArithmeticTensorProductFormulaPartVI 1.4 (mixed fabrics), 3.4 (stencils and moves) and 3.8 (sound moves and strategies); the auction and its cut use a good packed row, a valid pattern, tiles, an honest seller, loads and W, and piles through 5.1, and none of those three. The line of 7.1 (line 505) lists 2.4 (the greedy mixer), while a turn uses only the deck of 2.5 and the mixers of 2.3. They come from expanding the ranges 1.2–1.4, 3.1–3.8 and 2.3–2.7. They create no cycle, but a section is scheduled behind what its line lists; listing the sections used, as the line of 7.2 does, would be exact.

## C03 — The key `core = true` sits on a roadmap whose objects are those of roadmaps that leave it out

`metadata.toml` has `topic = "math.CO"` and `core = true`. What the roadmap builds is protocols with soundness clauses, query trees, branching programs taken from a dictionary, and gate budgets of maps between encoded types. The three roadmaps on main that build the neighbouring objects (DecisionTreeComplexity, which this package adds to, CommunicationComplexity and ComparisonSortingAndSelection) all have `topic = "math.CO"` and no `core` key; ArithmeticTensorPrices, of the same family, has `math.NT` with the key. Classed by what it builds, this part would leave the key out as those three do; classed with its family, it would carry the family's topic. Either is consistent; the present pair is neither.

## N01 — "which this roadmap adds" on two *Needs* lines is a remark, and it dates the text

The *Needs* lines of 2.1 and 2.2 (lines 171 and 188) read "DecisionTreeComplexity Layer 1 (its section on decision trees with values in any set, which this roadmap adds)". The layer-and-title form is right while the section is not on main; the clause "which this roadmap adds" is a remark inside a paragraph of prerequisites, and is no longer true to a reader once the section is there. The scope and the supplier contracts already say who adds it.

## N02 — The abbreviation AP2 is defined and never used

Conventions, line 19, ends "AP2 is ArithmeticTensorPricesPartII"; the README writes the full name everywhere else.

## N03 — Three lines exceed 100 characters

Lines 12 and 26 of `Suggested.lean` (125 and 102 characters, in the module docstring), and line 26 of the added unit (107 characters), in a supplier README that wraps at 100.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ArithmeticTensorProductFormulaPartVII/Suggested.lean`, from the content repository: exit 0, no message (the file declares nothing, and its one import exists at the pin). The supplier's `Suggested.lean` on main followed by `additions/dtc-decision-trees-with-values.lean`: exit 0, `sorry` the only warning, on the four added theorems and the seventeen the file already has. No `set_option`, no sorry'd data, no machine path in any file of the folder.

**One-tactic probe.** The package's own file has no theorem. On the four theorems of the addition, `simp` fails on each ("made no progress") and `rfl` fails on `eval_bind`; each needs an induction on the tree or on the depth. None is padding.

**Headline theorems.** From the Summary: composition (1.4), one step of a strategy (8.5), the press at one scale (9.3 and 10.5), the feedback class (11.1 and 11.2). None is statable at the pins: neither library has a scale, a dictionary, a prepared network, a fabric or a dual-test price (searched by object in the pinned Mathlib and Tau Ceti; the only trees with values that Tau Ceti has are those of R02). The module docstring names each headline with what it lacks, and nothing is stated in its place.

**Library names opened at the pin.** Mathlib: `Nat.card_fun` (SetTheory/Cardinal/Finite.lean), `Finset.prod_univ_sum` (Algebra/BigOperators/Ring/Finset.lean), `Fintype.prod_sum_type` and `Fintype.sum_prod_type` (Data/Fintype/BigOperators.lean, the second by `to_additive` from `Fintype.prod_prod_type`), `Function.extend` and `Function.Injective.extend_apply` (Logic/Function/Basic.lean), `Function.Embedding.nonempty_of_card_le` (Data/Fintype/EquivFin.lean), `Nat.clog` with `Nat.clog_zero_right : clog b 0 = 0` (Data/Nat/Log.lean), `SignType`. Tau Ceti: `TauCeti.DecisionTree`, `.eval`, `.depth` (TauCeti/Combinatorics/DecisionTree/Basic.lean). All exist as cited.

**Sources: the seeded sample.** Each row was read in the library file named, at commit 25d68c0 (OAI26lib line numbers are those of the worker's extraction of each file).

| target | library declaration read | agrees? |
| --- | --- | --- |
| 1.3 | Press/Stage.lean: Stage (line 38), Draft (60), Draft.Sound (100) with its eleven fields, Advance (119), Run (123); Press/Run.lean: Advance.run (125) | yes: clauses 1–11 are the fields width_le, count, before, after, dict, gates, view, ok, load, test, near, with `length * charge − 1` in clause 6 and `0 < n` in Run |
| 2.1 | Press/Tree.lean: Tree (22), eval, time, bind, eval_bind, time_bind, Read (56), const, bit, le, bind, pair, pi | yes |
| 2.4 | Press/Check.lean: rad = H⁸ (21), Report = K → Fin rad, Mark, Claims (32), probe = p^256, scan_check (83); Press/Validator.lean: Validator, Need (48), build (54) | yes: the five hypotheses of build are those of 2.4(i), with `maxInputs = p^128` and `Nonempty S` |
| 3.5 | Press/Start.lean: origin (32), big = E·s^500 (35), start (123) | yes: `weight.a ≤ M`, `weight.b ≤ M`, `big ≤ limit`, an embedding of the six directions, conclusion `Advance origin (stage weight limit) 0 1` |
| 4.3 | Press/Offer.lean: Honest (168), seller (173); Press/Sale.lean: quote (152), Good (177) | yes: for every J and cap, from `Stamp.Offers market (Demand k D) N L H B` |
| 6.1 | Press/Auction.lean: risk (32), Wins (81), total (113), balance (121), cut (185) | yes: `risk N W = W + (N + 1)·(2W)`, and the two hypotheses of the cut as written |
| 7.1 | Press/Format.lean: Turn (66), Z (105), next (135); Geo: rounds n k l = (n + l + 1)·2^k | yes: bases `B × L`, sockets `C × Vec k × J`, progress `τ^100·progress` |
| 7.2 | Press/Protocol.lean: cap = p^2040 (24), goal (27), Protocol (44) | yes: the four bounds, low, high, valid, bound with `2·budget` |
| 8.4 | Press/Layer.lean: layer (159) | yes: `n + 3 ≤ p` gives `Advance … n 3` to a stock of `t.next` |
| 9.5 | Press/Tune.lean: armed (63), whose proof takes the strategy from `Technique.exists_strategy` and nothing else from the failure of a flat; Press/Iteration.lean: compressed (152) | yes: with a strategy for the stamp class's rates given, the same four eventualities give Armed, and 9.3 gives Compressed; the form is the README's own, as its Status says |
| 10.1 | Press/Index.lean: window (79), fit (83), stage (90) | yes: strict `< aim + target`, canonical offsets and totals |
| 10.5 | Press/Finale.lean: feedback (131); Deploy/Result.lean: deploy (78), for every scale | yes |
| 11.1 | Press/FeedbackAPI.lean (17), Press/Result.lean (15) | yes: `1 ≤ k` is bound and unused; the instance takes Technique, Stamp.API and DeployAPI |
| 11.2 | Press/Technique.lean: Technique (81) asks `0 < n` and `¬ Flat n`; Result.lean | yes: nothing but the strategy uses the failure of a flat |
| 11.3 | the files of the bullets; PartV design 1.3(vi), 2.3(e), 6.4(e); PartIX design 2.1(a), 2.2(c) | yes |

Layer 12 (not in the sample, read for the wording check): ATG Lemma 9.2 on printed p. 37, Lemma 10.1 on p. 39, Section 10.6 on p. 47, Lemma 11.1 on p. 51; OAI26 Theorem 13.1 on p. 63, Lemma 13.3 on pp. 68–69. All as cited.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(i) | I = ∅; one bit used twice for {0,1}² | 2^vol scratches read the one element, fee 0; words 01 and 10 read by 0 scratches against 2^(vol−2) | holds; distinctness needed | none |
| 1.2 | [l, l); l > h; A = ∅ | reserved iff every dictionary has 𝒫; never reserved; `Nat.clog 2 0 = 0`, empty family | Checks true | none |
| 1.3(i), Check | identity draft, λ = 0 | width 0 ≤ 0; empty tape before and after every depth; gate budget 0·charge − 1 = 0, met by a free map (PartIV 3.3, rule 3); audit = empty product 1 = [true]; clause 11 by reflexivity | holds; Run(s, s; 0) false by `0 < n` | none |
| 1.4(i) | l = 0; precision count | (n·charge − 1) + (0 − 1 truncated to 0) + 1 = n·charge > n·charge − 1; aim − 2E = 64rE − 2E ≥ 32rE ≥ qual(n); qual(n + l) < qual(n) strictly, as PartIV 2.1(v) asks; seed bits n·(E/H)·2^(10⁹·dp) ≤ E since (10⁹ + 1)·M·S ≤ 10·S²; fee ≤ 2k·n·E/p^13 ≤ E | holds; l > 0 needed | none |
| 2.1, Check | parity of two bits | time ≤ 1 everywhere forces both children of the root to be leaves (each is reached by some inbox), so the value depends on one bit | Check true | none |
| 2.2 | n = 0, 1, 2; Q = {T} | 0 < 1, 1 < 2, 3 < 4; the run leaves Q after one step | holds | none |
| 2.3, Check | A = C = 𝔽₂, ℓ = 1, bits 1, 0, 1 | (1 + 2·#I)·2; sum 0, output 1 − 2·0 = 1 | holds | none |
| 2.4(i) | sum of statistics ≥ rad; one false proposition | clipped value rad equals no report (reports < rad); failure coordinate ≥ 1; laps ≤ (q/p^300)·p^256 ≤ q ≤ 8·m·q | holds | none |
| 3.2(i), Check | one self-looped position of width 1 | [y_out = y_in]: 1 + 1 = 2 = 2^W; (−1)^(y_out): 1 − 1 = 0 | holds, bound attained | none |
| 3.4(i), Check | limit 0, exponent −aim and aim − 1 | 2^(−aim) is aim-close to 0; \|2^(aim−1) − 2^aim·d\| ≥ 2^(aim−1) > 2^(−aim) | sharp | none |
| 3.5, Check | the unlaning | hi + lo + bl = dH; H/q = 2^(20·dp) = 2^hi | bijection | none |
| 4.1, Check | the empty tile | value 1; one ticket, cash 1; \|1\| ≤ 2^0 and 1 ∈ 2^0·ℤ (PartIV 2.2(iv)); 0 ≤ N·0 and 0 ≤ x + tax | good panel | none |
| 4.2(i) | direction of the implication; y = 0 | a shape's market has only positive costs, so the hypothesis of PartIV 10.1(c) is that of the tile's quote; μ = 0 gives x + 0·y | a tile's quote is a stamp quote, as stated | none |
| Conventions, 𝒞_ℚ | a smaller family | fewer members, so more quotes; a fee must meet more quotes, so fewer fair fees; soundness then quantifies over fewer fees | sentence true (agrees with PartVI 3.5, 3.6, 3.8 API) | none |
| 5.2 | m = 0, 1, 2; a row with no position | m = 1: digits give −1, 0, 1, not 2; 1 = 1 + 2·0 = −1 + 2·1; m = 0 with a position: no ι, 0 = 0; without: 1 = 2^0·1 | holds; strict bound needed | none |
| 5.3 | size of a cell's signs | 2^(Σ mass)·2^pile ≤ 2^(2·pile) < 2^m when 2·pile < m | holds | none |
| 6.1 | W = 0; N = 0, W = 1, L = 1, ζ = 0 | risk 0; risk 3, budget ≥ 2, H·(budget + 1) ≥ 3; masses (N + 1)·Σ loads = (N + 1)·2W, plus W for 2^W assignments | holds | none |
| 7.4, 7.5 | the by-hand bounds | port total ≤ H·p^2002 < H⁸; laps 2^(h+lo) ≤ 2^(lo+20·dp) ≤ 2^(lo+1700·dp) = q/p^300; N₀·2^k ≤ (dH + 1)·M² ≤ p³, queries ≤ p^131 ≤ p^256 | hold | none |
| 8.3 | piles and capacity | mass ≤ 2^k·loadCap ≤ τ·p^2002; N·mass ≤ p^2004 ≤ p^2040; cell pile ≤ 3τ³·loadCap ≤ τ^100·loadCap; 2·p^2002 < p^2040 | hold | none |
| 8.5 | x = E/r^4000; the slack | goal = 128rE + x ≤ r²·E = r^4002·x for r ≥ 129, and R ≥ 10^54; risk ≤ (2τ + 3)·x; L·(budget + 1) > r^9991·x; #(B × Z) ≤ progress·(E·s^400/H)·H/p^2000; the library's hypothesis is `r·x + x/r⁶ ≤ y` with the floor | holds | none |
| 9.2 | last = 0; the first limit | x = 2·base(j): x/4 + x/r⁶ ≤ x/2; target·s ≥ 2E − s ≥ E from S ≥ 4000·R + 1 and s ≤ E; 100·τ·501·S·τ ≤ M·S = dp | holds | none |
| 9.3 | n = 1 + 3·steps | steps ≤ 501·S·M, so n + 2 ≤ p = 2^(M·S) | holds | none |
| 10.3, Checks | quota, precision | n·rent ≤ T²/p⁴; p^(−4) + r^(−1500) + r^(−1100) ≤ r^(−1000); 32rE − n ≥ 31rE ≥ 10rE | hold | none |
| 11.1, 11.2 | k = 0; k ≥ 1 | no scale has dimension 0 (1 ≤ k is part of a scale), so Large_0 of anything holds; the library's instance ignores `1 ≤ k` | hold; 11.1 is the class of PartIV 8.1 | none |
| Scope, last paragraph | a comparison tree as a tree over (i, j) | eval and cost agree on y(i, j) = [x i < x j]; `CompTree.eval_bind`, `CompTree.cost_bind` are clause (a) there | sentence false | R02 |
| Addition 1.5(a) | T = leaf a; a leaf counted as cost 1 | cost (k a) = 0 + cost (k a); with the wrong cost 1 + cost (k a) ≠ cost (k a) | holds; Check tells the two costs apart | none |
| Addition 1.5(b) | n = 0, 1, 2; a leaf; two levels | `subtreesBelow`: 0 < 1; 1 < 2; 1 + 2 = 3 < 4; bound 1 + 2·(2^n − 1) = 2^(n+1) − 1 | holds | none |
| Addition 1.5(c), Check | v, then v again on false, then w on true | depth 3; costs 1 (x v = true) and 2 (x v = false); the path false, true is followed by no input | depth ≥ largest cost, strict here | none |

**Supplier citations.** One row for each section of another roadmap cited on a *Needs* line, with the sections that cite it. Parts IV and VI were read as their accepted designs on the board, Part V as its submitted design there, the three open roadmaps at the heads of their pull requests, DecisionTreeComplexity on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.4 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual-test prices, wire pseudometric |
| 5.2 | BooleanCircuitsAndBitArithmetic §4.4 | yes | yes | (ii) signed-digit strings of length m + 1 |
| 2.1, 2.2 | DecisionTreeComplexity Layer 1 | yes | yes | the unit added by this package (id 1.5); on main Layer 1 ends at 1.4 |
| 9.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flats, (F_d) |
| 1.4, 3.1, 8.5, 9.1, 9.2 | ArithmeticTensorProductFormulaPartIV §1.1 | yes | yes | scales, their numbers and relations |
| 9.4, 9.5, 11.1, 11.2 | ArithmeticTensorProductFormulaPartIV §1.2 | yes | yes | Large_k; (i) conjunction and monotonicity |
| 1.3, 1.4, 3.4, 3.5, 8.3, 10.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes | closeness; (i) monotone, (ii) sums, (iii) shifts, (v) transitivity (strict), (vi) far terms |
| 4.1, 4.3, 6.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes | yes | Bal; (i) cut, (ii) transfer, (iii) products, (iv) one term, (v) sums |
| 1.3, 3.1, 3.4, 3.5 | ArithmeticTensorProductFormulaPartIV §3.1 | yes | yes | encodings, widths, Gates |
| 1.3, 1.4, 8.4, 10.3 | ArithmeticTensorProductFormulaPartIV §3.3 | yes | yes | cost rules 1–4 and rule 11 (ready encodings, 1024·width) |
| 7.3, 8.1 | ArithmeticTensorProductFormulaPartIV §4.2 | yes | yes | (iv) batched lookup |
| 1.1, 1.4, 3.3, 10.4 | ArithmeticTensorProductFormulaPartIV §6.1 | yes | yes | pages, exteriors, scratches, taggable workers |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.2 | yes | yes | commands and plans |
| 3.5, 9.1, 10.3, 10.4 | ArithmeticTensorProductFormulaPartIV §6.3 | yes | yes | prepared networks, unlanings, coeff_g, g(υ, x) |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.4 | yes | yes | Feedback(c), at precision 10·r·E |
| 11.1 | ArithmeticTensorProductFormulaPartIV §8.1 | yes | yes | the feedback class (F), for k ≥ 1 |
| 1.2, 1.3, 2.1, 2.2, 2.4, 8.4, 10.3 | ArithmeticTensorProductFormulaPartIV §9.1 | yes | yes | processors (output after 8·m·q steps), dictionaries, jobs, uses, tasks |
| 10.4, 10.5, 11.1, 11.2 | ArithmeticTensorProductFormulaPartIV §9.4 | yes | yes | Deploy(c), at every scale; the deployment class |
| 4.2 | ArithmeticTensorProductFormulaPartIV §10.1 | yes | yes | markets, requests, quotes (c) |
| 4.1, 4.3 | ArithmeticTensorProductFormulaPartIV §10.2 | yes | yes | keys, loads, forms, tickets |
| 4.3, 8.5, 9.1, 9.2, 9.4, 9.5 | ArithmeticTensorProductFormulaPartIV §10.3 | yes | yes | sound forms, Offers, the stamp class |
| 11.2 | ArithmeticTensorProductFormulaPartV §6.1 | yes | yes | 𝒞-meshes (board text of its design) |
| 3.2, 3.4, 3.5, 6.1, 7.4 | ArithmeticTensorProductFormulaPartVI §1.2 | yes | yes | frames, ports, fabrics, goodness |
| 3.2, 3.4, 3.5, 6.1, 7.2, 7.4 | ArithmeticTensorProductFormulaPartVI §1.3 | yes | yes | load, W, potential; (i) Σ load = 2W, (ii) W ≤ potential |
| 3.2, 3.4, 3.5, 6.1, 7.2, 7.4 | ArithmeticTensorProductFormulaPartVI §1.4 | yes | yes | mixed fabrics |
| 7.1, 7.3, 7.4, 7.5 | ArithmeticTensorProductFormulaPartVI §1.5 | yes | yes | repacking; (iv) keeps goodness, W, potentials |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.3 | yes | yes | mixers of type (n, h, k, l) |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.4 | yes | yes | the greedy mixer (not used by the statement citing it) |
| 7.1 | ArithmeticTensorProductFormulaPartVI §2.5 | yes | yes | (iii) the deck of (n + l + 1)·2^k mixers |
| 7.1, 7.3, 7.4, 7.5 | ArithmeticTensorProductFormulaPartVI §2.6 | yes | yes | dispersion |
| 7.1, 7.3, 7.4, 7.5 | ArithmeticTensorProductFormulaPartVI §2.7 | yes | yes | scores, banks; (v) least bank gives a mixed repacking |
| 4.1, 4.2, 6.1, 7.1 | ArithmeticTensorProductFormulaPartVI §3.1 | yes | yes | markets (positive costs), shapes with S, A, R, L, C, T |
| 4.1, 5.1, 6.1 | ArithmeticTensorProductFormulaPartVI §3.2 | yes | yes | layouts, plans, patterns, boxes, cells |
| 5.1, 6.1, 7.2 | ArithmeticTensorProductFormulaPartVI §3.3 | yes | yes | valid patterns |
| 6.1, 7.1, 7.3, 7.4 | ArithmeticTensorProductFormulaPartVI §3.4 | yes | yes | stencils and moves |
| 4.2, 4.3, 6.1 | ArithmeticTensorProductFormulaPartVI §3.5 | yes | yes | 𝒞-quotes; the case 𝒞_ℚ |
| 4.1, 4.3, 6.1, 7.2, 8.3 | ArithmeticTensorProductFormulaPartVI §3.6 | yes | yes | fees, fairness with constants A, B |
| 5.1, 6.1, 7.2 | ArithmeticTensorProductFormulaPartVI §3.7 | yes | yes | kept widths, best mode, piles, outcomes |
| 6.1, 8.5, 9.1, 9.4, 9.5, 11.1 | ArithmeticTensorProductFormulaPartVI §3.8 | yes | yes | (d) sound moves, (e) strategies, (f) the strategy class |
| 11.2 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes | 𝒞-meshes |
| 9.5, 11.2 | ArithmeticTensorProductFormulaPartVI §7.1 | yes | yes | (M_𝒞) and (M) |
| 9.5, 11.2 | ArithmeticTensorProductFormulaPartVI §7.4 | yes | yes | (iv′) strategies under (M) |

In prose only: PartIV §8.1 names this roadmap for the proof of (F), by the filed numbering "§11(i)", which is 11.1 here; PartVI §7.1 (Remark) and its consumers list leave the conclusion under (M) to this roadmap; PartV 1.3(vi), 2.3(e) and 6.4(e), and PartIX 2.1(a) and 2.2(c), state what 11.3 says of them, and PartIX 2.2(c) cites 11.1(i) of this roadmap with the instance of the strategy class from PartVI 7.4(iv′) and PartV 6.4(e).

**Supplier order.** Output of the dependency check: `depcheck: 81 roadmaps, 303 edges, 0 problem(s)`; no UPWARD or CYCLE line. Output of the section check on the README as it stands: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 595a181)` and `sections: 0 finding(s) against d6212b789d01`; R01 says why the second line does not cover Parts IV, V and VI. By reading: every supplier named is earlier in the merge order than this roadmap, except Part V, which is not in it yet (see Not verifiable); Part IX is named in prose and as a consumer only, on no *Needs* line; no gap and no "must provide" line anywhere.

**The addition to DecisionTreeComplexity.** It goes to a roadmap on main, at the end of Layer 1, after 1.4 and before `### Examples`, with the next free id: "1.5" occurs in that README only as "Huang, Theorem 1.5", a source's number after its author. It has the form of the layer's units (a `###` heading, prose with backticked names, Checks, `*Needs:* 1.1.`), no record line and no source line; its three clauses are proved by the inductions its Route names. Every backticked name of the unit is declared in its Lean file, and the elaborated statements are those of the prose. The supplier's scope leaves out "the size of decision trees"; clause (b) counts the subtrees of one tree and defines no measure of a function, as the unit says. No open pull request and no other package adds a section to that layer. What the unit does not say about comparison trees is R02.

**Duplication.** Searched by object in the open roadmaps and on main: "query tree", decision trees with values, honest sellers, the feedback class, sections of DecisionTreeComplexity beyond 1.4: no roadmap states any of them. Signed digits are BooleanCircuitsAndBitArithmetic §4.4 and are cited, not restated. In the pinned libraries the one overlap is R02.

Overlap check: read BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalization, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, CommunicationComplexity, ComparisonSortingAndSelection, ArithmeticTensorPrices (the scope and ownership section of each); signed digits and batched lookup: BooleanCircuitsAndBitArithmetic; flats: ArithmeticTensorProductFormulaPartIII; closeness of rationals: ArithmeticTensorPrices, through ArithmeticTensorProductFormulaPartIV §2.1; comparison trees: ComparisonSortingAndSelection (R02); protocols as trees of two parties (CommunicationComplexity) and the compression property in a reading (NoPatchRuleByDiagonalization §3.4) are other objects than the protocols and the property Compressed here; nothing else shared.

Downstream use: the feedback class (F) of ArithmeticTensorProductFormulaPartIV §8.1, which ArithmeticTensorProductFormulaPartIX 2.1 and 2.2(c) consume as 11.1(i), 7 clauses: k ≥ 1 → PartIV §1.1; (F_(k+1)) fails → ArithmeticTensorProductFormulaPartIII §2.1 on ArithmeticTensorPricesPartII §8.4; Large_k → PartIV §1.2; Feedback → PartIV §6.4; the strategy class → PartVI §3.8(f), instance PartVI §7.4(iv′) with PartV 6.4(e); the stamp class → PartIV §10.3, proved in its §10.4; the deployment class → PartIV §9.4. In Lean: not statable, for the reason the docstring gives; no trial statement can be written against carriers that no file has.

Downstream use: one step of a strategy (8.5), 6 clauses: a sound move → PartVI §3.8(d); the size bound τ → 9.1 (complexity); fitting offers → PartIV §10.3; a stock at (weight, limit) → 3.4; Advance on three slots → 1.3 and 8.4; the inequality on y → 8.5 itself, with the floor of x/r⁶ as in the library.

Filed text: 12 sections compared (board issue 40869); departures: none. Sections §§1–12 are carried in 1.1–1.4, 2.1–2.4, 3.1–3.5, 4.1–4.3, 5.1–5.3, 6.1, 7.1–7.5, 8.1–8.5, 9.1–9.5, 10.1–10.4, 11.1–11.3 and 12.1–12.2, with their statuses (T1, T2, "proved in the library") and their nine comparisons. The citations of Parts IV, V, VI and IX follow those parts' numbering on the board (Part VI by the table in its design: "§1" is 7.1, "§4(d)–(f)" is 3.8, "§11(iv), (v)" are 1.5 and 2.7); the filed addition "to DecisionTreeComplexity §1.1" is the new section 1.5 at the end of that layer; the filed line numbers of the library are given as declaration names. Beyond the filed text: 1.1(ii), the per-scale forms 9.3 and 10.5, the convention on 𝒞_ℚ, and the Checks; each is covered by the rows above.

Source independence: 21 passages compared with 3 sources (the 15 sampled sections against the library's declarations and docstrings, the docstrings of Stage.lean and Technique.lean, the header comment of Tune.lean, the risk of Auction.lean, ATG Lemma 10.1 and OAI26 Lemma 13.3), none shared beyond names, formulas and constants; largest share OAI26lib, 42 of the 44 Locators lines; contents compared with OAI26lib: it is a folder of files with no table of contents, and the order of the layers is forced by their dependency lines (2.4 needs 1.2; 3.4 needs 1.3; 4.1 needs 3.2; 5.1 needs 4.1; 6.1 needs 5.3; 7.2 needs 6.1; 8.1 needs 7.5; 9.1 needs 8.5; 10.4 needs 9.1; 11.1 needs 10.4): independent. ATG's Sections 9, 10 and 15 are not followed.

Research link: 11.1 is the feedback class of the induction on the dimension by which the OpenAI collection obtains flats over ℚ on every ℝ^n, the input of its arithmetic statements toward order ≤ rank for elliptic curves; its manuscript counterpart is ATG (OpenAI, 2026), Lemma 10.1 and Section 15.3, unrefereed. Rests on the README's Summary and Layer 12, and on ATG as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is carried by OAI26lib (openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats/Press, read at commit 25d68c0), which meets the tests of published mathematics, personal mathematics and importance and fit; no refereed source states them. Field: mathematics, combinatorial constructions inside a number-theoretic induction.

## Not verifiable

- OAI26lib was read as text; nothing of it was built here. "Proved in the library" was checked as the presence of a closed term at the declarations named in the sample table, not for the files outside the sample (among them Seed.lean, Cashier.lean, Builder.lean, Branch.lean, Cache.lean, Order.lean, Meter.lean).
- The edge from 11.2 to ArithmeticTensorProductFormulaPartV §6.1 was not tested by the dependency check: Part V is a submitted design and is not in the merge order. Its section 6.1 exists and states meshes as used, and its own *Needs* lines name only Parts II and III, so it can be placed before this roadmap; I could not confirm the place it will take.
- The by-hand inequalities of 2.4, 7.4, 7.5 and 8.5 that the library proves with its own tactic were recomputed in orders of magnitude from the relations of a scale, not derived line by line.

Automatic checks set aside as false positives: the four citations reported as found nowhere (PartIV §2.2, PartVI §7.1, PartV §6.1, PartIX §2.2) exist in the designs on the board.

## Source issues

- none

## For the human reviewers

- Process: Parts IV, V and VI exist only as board designs, so this package cannot both carry section signs (R01) and pass the section check until they are submitted. Whether it waits is yours to decide.
- Licence: the addition's `ValuedDecisionTree` with `eval`, `cost`, `bind`, `eval_bind`, `cost_bind` has the shape and one name of `Tree`, `eval`, `time`, `bind`, `eval_bind`, `time_bind` in openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats/Press/Tree.lean (Apache-2.0).
- Scope of the result: README 11.3 says that 11.1 holds vacuously once ArithmeticTensorProductFormulaPartIX §2.2(c) is proved, and that the hypothesis (M) of 11.2 is not known to hold.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "505176d20f4e743c421d890ce60fd13a9b5566e2", "job": "REV-PKG-ArithmeticTensorProductFormulaPartVII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
