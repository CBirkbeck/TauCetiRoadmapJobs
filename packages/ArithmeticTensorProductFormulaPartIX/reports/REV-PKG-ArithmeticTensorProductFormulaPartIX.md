<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43518#issuecomment-7979377326 -->
Review (claude) of c58be53

Verdict: needs_changes

**Source independence:** 27 passages compared with 4 sources (20 manuscript locators; the docstrings of Close.lean, Machine.lean, Plant.lean, ReductionAPI.lean, Backing/Defs.lean, System.lean and VolAPI.lean against the README's prose and the Lean file's docstrings), none copied; longest shared runs 8 words, in attributed reports of OAI26RHE Theorem 3.5(1) and Definition 3.28; largest share OAI26lib, 21 of 26 locator lines; contents compared with ATG (its Sections 5–15) and OAI26RHE chapter 3: independent, only Layers 1–2 meet ATG Sections 9–15 and not section by section; OAI26lib is a library of folders with no order of chapters.

**Research link:** Layers 1–2 close the induction on the dimension of a flat of OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8; Layer 3 is the counterpart of Theorem 3.5 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Both are unrefereed preprints; the line rests on the README and on those texts.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the OpenAI collection's library (openai/math at 25d68c0, files opened) carries 1.5, 2.2(c), 3.1, 4.4, 5.4 and 7.2. Field: mathematics. Authors: OpenAI; no match with the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Five supplier citations of 2.2 are written without a section sign, so the tools that build the merge order do not see the edges to Parts V, VII and VIII

   The `*Needs:*` line of 2.2 (README line 219) and the Dependencies paragraph of Layer 2 (line 260) write `ArithmeticTensorProductFormulaPartV 6.4`, `ArithmeticTensorProductFormulaPartV 7.3`, `ArithmeticTensorProductFormulaPartV 10.1`, `ArithmeticTensorProductFormulaPartVII 11.1` and `ArithmeticTensorProductFormulaPartVIII 14.2`, while every other citation on the two lines carries `§`. An id with no sign of its own is read as possibly this roadmap's, and this roadmap has a section 7.3; so the supplier edges behind the classes (F), (S) and (B), on which the headline 2.2(c) rests, are in no schedule, and nothing warns of it. The route, the Status line and the supplier contracts of the same section do write the signs, so the README also disagrees with itself about how these sections are cited.

   How I know. The section check on the README as it stands lists the roadmaps whose citations it read against open heads: Parts I, III, IV and VI, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and BooleanCircuitsAndBitArithmetic. ArithmeticTensorProductFormulaPartVIII is not among them, although it is an open roadmap pull request (8092) whose README has `### 14.2 The speed class` with clause (c). On a copy with the five signs restored and nothing else changed, the same check reads Part VIII as well, resolves §14.2, and prints four lines saying that no roadmap is named ArithmeticTensorProductFormulaPartV or ArithmeticTensorProductFormulaPartVII; the dependency check counts 86 roadmaps and 357 edges on that copy against 87 and 358 on the README as it is, so the two spellings give different graphs.

   The smallest change: write `ArithmeticTensorProductFormulaPartV §§6.4, 7.3 and 10.1`, `ArithmeticTensorProductFormulaPartVII §11.1` and `ArithmeticTensorProductFormulaPartVIII §14.2` on both lines. Part VIII then resolves today. The four lines about Parts V and VII state the present situation truthfully (Part V is a design on the board, Part VII a package on the board; neither is a roadmap pull request yet) and belong in the report of whoever ports the roadmap; they are no reason to hide the citations. Which of these parts is admitted first is not the author's to settle and is put to the human reviewers below.

**Summary.** The mathematics of the package stands: every Check and constant I recomputed agrees with the statements, the sampled locators hold in the texts, the Lean file elaborates with `sorry` as its only warning, and no filed statement is dropped or altered. One finding blocks: on the `*Needs:*` line of 2.2 and in the Dependencies of Layer 2, five supplier citations are written without a section sign, so the repository's tools do not read them and three supplier edges are lost. There are three small corrections and three format notes, none blocking.

## C01 — The section added to ArithmeticTensorPrices is cited as §8.6, an id that the open pull request of ArithmeticTensorProductFormula gives to another section

The unit `additions/holder-inequality-for-soft-maxima.md` carries the id 8.6, the next free one in Layer 8 of ArithmeticTensorPrices on main (its last unit is `### 8.5 Geometric prices`), and the README cites it as ArithmeticTensorPrices §8.6 (Conventions, the route and Dependencies of 5.3, Scope and ownership, the supplier contracts). At the head of roadmap pull request 7719 (ArithmeticTensorProductFormula, a supplier of this roadmap, which therefore merges first), ArithmeticTensorPrices has `### 8.6 Archimedean local prices` and `### 8.7 Soft maxima at large width and countable families`. The second to merge renumbers its addition and its citations: here the unit becomes §8.8 and the five citations follow it. Until then a reader who opens the supplier at that head finds archimedean local prices under §8.6.

## C02 — The `*Needs:*` line of 5.3 cites the whole of Layer 8 of ArithmeticTensorPrices where its route uses one unit of it

Line 480 reads `ArithmeticTensorPrices §8.1; ArithmeticTensorPrices Layer 8`, while the Dependencies paragraph of Layer 5 (line 519) says `ArithmeticTensorPrices §§8.1 and 8.6`, and step 1 of the route uses only Hölder's inequality with its case of equality. The two lines should name the same sections: cite the added unit by its id on the `*Needs:*` line as well (with C01, whichever id it then has).

## C03 — `Matrix.kroneckerPi` is listed under "From Mathlib" but is a Tau Ceti declaration

The last bullet of "From Mathlib" (line 773) lists `Matrix.kroneckerPi` among Mathlib's names. Mathlib at the pin has `Matrix.kroneckerMap` (Mathlib/LinearAlgebra/Matrix/Kronecker.lean) and no `kroneckerPi`; the declaration is in TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean, namespace `Matrix`. A reader who searches Mathlib for it finds nothing. Move the name to "From Tau Ceti". The other 50 library names of the README exist where they are cited.

## N01 — The bullet "Clause labels" of the Conventions says which sections and clauses "this roadmap adds" (1.1–1.4, 2.1(a′), 2.3, 4.1, 4.3, 4.4(iii), 5.1) without saying to what; a reader a year on cannot tell. Say that these are the labels the other parts do not cite.

## N02 — The manifest's locator for OAI26lib does not list several files the README cites: ExtendedRiemannHypothesis/Price/Tangent.lean and Residue.lean (4.1), BSD/RADCOM/Join/Part03.lean and BSD/RADCOM/C02/Sep/CrossUpper.lean (7.3), and under HeckeWeil/Flats the files Stamp.lean, Deploy/Result.lean, Press/FeedbackAPI.lean and the folder Euc (2.1, 2.2).

## N03 — A sharper Check for 4.4(i) would refute the statement itself, not only its construction: on ℚ with the 3-adic norm and a tariff of scale λ whose absolute value is |·|₂, the scalar T = 2 at one point has ‖T‖₃ = 1 and T̄ = 2 ≠ 0, so clause (1) of a lower reduction would read 0 ≤ λ·ln|2|₂ = −λ·ln 2, which is false; no lower reduction exists there.

## Questions for the author

- The third bullet of "Downstream consumers" says that with 2.3, E-flats in the sense of GaussianModelsFromPlanarPrices exist on every real inner product space over every field of characteristic 0. I read the sentence of ArithmeticTensorProductFormulaPartIII (Conventions, "The word flat") that it rests on, but did not find where GaussianModelsFromPlanarPrices defines its E-flats over a general field. Is the statement meant at that generality, and should it be a target if a consumer is to rely on it?

## Supplier citations

Every item of a `*Needs:*` line that cites another roadmap, read at the place named: "main" is the roadmap repository's main branch, "open head" the head of the roadmap's open pull request, "board package only" the accepted package of Part VII on the board (head 906c8ef), "board design only" the design of Part V on the board (its last review asks for changes).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ArithmeticTensorProductFormulaPartIV §1.1 | open head | yes | scales, the tower, exact divisions |
| 1.1 | ArithmeticTensorProductFormulaPartIV §3.1 | open head | yes | encodings, Gates |
| 1.1 | ArithmeticTensorProductFormulaPartIV §3.3 | open head | yes | cost rules (1)–(3) |
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.1 | open head | yes | pages, n_ex, settings of P/J⁸ bits |
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.2 | open head | yes | commands, plans, C_pl = E/J⁶ |
| 1.1 | BooleanCircuitsAndBitArithmetic §3.2 | open head | yes | sums over solutions are sums over inputs |
| 1.2 | ArithmeticTensorProductFormulaPartIV §1.1 | open head | yes | scales, the tower, exact divisions |
| 1.2 | ArithmeticTensorProductFormulaPartIV §6.1 | open head | yes | pages, n_ex, settings of P/J⁸ bits |
| 1.2 | ArithmeticTensorProductFormulaPartIV §6.3 | open head | yes | prepared networks, n_net = E·s^400/H |
| 1.2 | ArithmeticTensorProductFormulaPartIV §7.1 | open head | yes | partitions, fast functions |
| 1.2 | ArithmeticTensorProductFormulaPartIV §7.2 | open head | yes | socket and rail views, ret |
| 1.3 | BooleanCircuitsAndBitArithmetic §1.5 | open head | yes | derivations over a basis |
| 1.3 | BooleanCircuitsAndBitArithmetic §3.1 | open head | yes | unique solution of the gate equations |
| 1.3 | ArithmeticTensorProductFormulaPartIV §1.1 | open head | yes | scales, the tower, exact divisions |
| 1.3 | ArithmeticTensorProductFormulaPartIV §3.1 | open head | yes | encodings, Gates |
| 1.3 | ArithmeticTensorProductFormulaPartIV §6.3 | open head | yes | prepared networks, n_net = E·s^400/H |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.2 | open head | yes | sign sums with guesses |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.3 | open head | yes | cost rules (1)–(3) |
| 1.4 | ArithmeticTensorProductFormulaPartIV §4.2 | open head | yes | stable sorting, batched lookup |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.3 | open head | yes | prepared networks, n_net = E·s^400/H |
| 1.4 | ArithmeticTensorProductFormulaPartIV §7.1 | open head | yes | partitions, fast functions |
| 1.4 | BooleanCircuitsAndBitArithmetic §8.3 | open head | yes | bitonic merge |
| 1.4 | BooleanCircuitsAndBitArithmetic §8.4 | open head | yes | bitonic sorting network |
| 1.4 | BooleanCircuitsAndBitArithmetic §10.1 | open head | yes | batched lookup |
| 1.5 | ArithmeticTensorProductFormulaPartIV §1.1 | open head | yes | scales, the tower, exact divisions |
| 1.5 | ArithmeticTensorProductFormulaPartIV §1.2 | open head | yes | Large_k, (i) conjunction, (ii) a scale for k ≥ 1 |
| 1.5 | ArithmeticTensorProductFormulaPartIV §2.1 | open head | yes | (i)–(iii), (v), (vii) of closeness |
| 1.5 | ArithmeticTensorProductFormulaPartIV §5.1 | open head | yes | Paid, (pull), (mix), (i) |
| 1.5 | ArithmeticTensorProductFormulaPartIV §6.4 | open head | yes | Feedback at precision 10·r·E |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.2 | open head | yes | socket and rail views, ret |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.3 | open head | yes | Speed: r⁵·E, 2^(E·s^400), 2k·E − E/r^100 |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.4 | open head | yes | Trip: r·E, 2^(E·s^500), 2k·E − E/r^500 |
| 1.5 | ArithmeticTensorProductFormulaPartIV §8.1 | open head | yes | (F), (S), (D), (B) with k ≥ 1, 2, 2, 2 |
| 2.1 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes | flats, (F_E), (i) pull-backs |
| 2.1 | ArithmeticTensorProductFormulaPartIV §1.2 | open head | yes | Large_k, (i) conjunction, (ii) a scale for k ≥ 1 |
| 2.1 | ArithmeticTensorProductFormulaPartIV §8.1 | open head | yes | (F), (S), (D), (B) with k ≥ 1, 2, 2, 2 |
| 2.2 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes | flats, (F_E), (i) pull-backs |
| 2.2 | ArithmeticTensorProductFormulaPartIII §7.2 | open head | yes | (b) anchor from a flat, dim E ≥ 1 |
| 2.2 | ArithmeticTensorProductFormulaPartIII §14.1 | open head | yes | thermal families from an anchor |
| 2.2 | ArithmeticTensorPricesPartII §8.4 | open head | yes | (a)–(d): laws, compactness for every D, change of field, the plane |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.4 | open head | yes | the inputs at m, once for both readings |
| 2.2 | ArithmeticTensorProductFormulaPartIV §1.2 | open head | yes | Large_k, (i) conjunction, (ii) a scale for k ≥ 1 |
| 2.2 | ArithmeticTensorProductFormulaPartIV §8.1 | open head | yes | (F), (S), (D), (B) with k ≥ 1, 2, 2, 2 |
| 2.2 | ArithmeticTensorProductFormulaPartIV §9.4 | open head | yes | Deploy at every scale |
| 2.2 | ArithmeticTensorProductFormulaPartIV §10.4 | open head | yes | the stamp class holds |
| 2.2 | ArithmeticTensorProductFormulaPartV 6.4 (written without a sign: R01) | board design only | yes | (e) meshes where no flat on ℝ^k |
| 2.2 | ArithmeticTensorProductFormulaPartV 7.3 (written without a sign: R01) | board design only | yes | (iii) valid frames |
| 2.2 | ArithmeticTensorProductFormulaPartV 10.1 (written without a sign: R01) | board design only | yes | no trip at any scale given (F_k) |
| 2.2 | ArithmeticTensorProductFormulaPartVI §3.8 | open head | yes | (f) the strategy class |
| 2.2 | ArithmeticTensorProductFormulaPartVI §7.4 | open head | yes | (iv′) strategies from meshes |
| 2.2 | ArithmeticTensorProductFormulaPartVII 11.1 (written without a sign: R01) | board package only | yes | (i) the feedback class |
| 2.2 | ArithmeticTensorProductFormulaPartVIII 14.2 (written without a sign: R01) | open head | yes | (c) the speed class |
| 2.3 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes | flats, (F_E), (i) pull-backs |
| 2.3 | ArithmeticTensorPricesPartII §8.4 | open head | yes | (a)–(d): laws, compactness for every D, change of field, the plane |
| 2.3 | PlanarPricesInPositiveCharacteristic §1.2 | open head | yes | API: pull-backs along any map |
| 3.1 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes | coefficient fields, three families, density |
| 3.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes | (d) thermal families, (e) (AP), (BAP) |
| 3.1 | ArithmeticTensorProductFormulaPartIII §15.1 | open head | yes | (a) given (F_E), dim E ≥ 1 |
| 3.1 | ArithmeticTensorProductFormulaPartIII §15.2 | open head | yes | (b), (c) dimension by dimension |
| 4.1 | ArithmeticTensorProductFormula §1.3 | open head | yes | w = V₁, pair values, w(rS) = |r|w(S) |
| 4.1 | ArithmeticTensorPrices §8.1 | main | yes | soft maxima, shift, homogeneity |
| 4.1 | ArithmeticTensorPrices §8.4 | main | yes | local prices |
| 4.1 | ArithmeticTensorPrices §9.1 | main | yes | value with all legs at one site |
| 4.1 | ArithmeticTensorPrices §9.2 | main | yes | (c) moving a leg |
| 4.1 | ArithmeticTensorPricesPartII §1.1 | open head | yes | convexity in the placement (API) |
| 4.1 | ArithmeticTensorPricesPartII §1.2 | open head | yes | (a) translation invariance on E |
| 4.1 | ArithmeticTensorPricesPartII §1.3 | open head | yes | near end on ℝ² |
| 4.2 | ArithmeticTensorProductFormula §2.1 | open head | yes | tariffs, charge, ‖·‖_C, ‖·‖_op, full, cold |
| 4.2 | ArithmeticTensorProductFormula §2.3 | open head | yes | laws (1)–(6), exact prices |
| 4.2 | ArithmeticTensorProductFormula §3.3 | open head | yes | scored prices |
| 4.2 | ArithmeticTensorProductFormula §5.1 | open head | yes | generators, collapse, wires |
| 4.2 | ArithmeticTensorProductFormula §5.3 | open head | yes | hub prices, v and t |
| 4.2 | ArithmeticTensorProductFormula §5.4 | open head | yes | (c) laws, tilings, unit, good laws, strip |
| 4.3 | ArithmeticTensorProductFormula §2.3 | open head | yes | laws (1)–(6), exact prices |
| 4.3 | ArithmeticTensorProductFormula §2.4 | open head | yes | P/ln 2 is a local price |
| 4.3 | ArithmeticTensorProductFormula §4.1 | open head | yes | (b) atoms, single entries |
| 4.3 | ArithmeticTensorProductFormula §4.4 | open head | yes | (g) relocation, (h) joint convexity, translation |
| 4.3 | ArithmeticTensorProductFormula §5.4 | open head | yes | (c) laws, tilings, unit, good laws, strip |
| 4.3 | ArithmeticTensorPrices §8.1 | main | yes | soft maxima, shift, homogeneity |
| 4.4 | ArithmeticTensorProductFormula §3.3 | open head | yes | scored prices |
| 4.4 | ArithmeticTensorProductFormula §4.2 | open head | yes | (d) boxes, (e) products, scalars, shifts |
| 4.4 | ArithmeticTensorProductFormula §5.3 | open head | yes | hub prices, v and t |
| 4.4 | ArithmeticTensorProductFormula §5.4 | open head | yes | (c) laws, tilings, unit, good laws, strip |
| 4.4 | ArithmeticTensorProductFormula §7.1 | open head | yes | (a) limit, (b) isomorphisms, (c) products |
| 5.1 | ArithmeticTensorProductFormula §4.1 | open head | yes | (b) atoms, single entries |
| 5.1 | ArithmeticTensorProductFormula §4.2 | open head | yes | (d) boxes, (e) products, scalars, shifts |
| 5.1 | ArithmeticTensorProductFormula §4.3 | open head | yes | (f) direct sums, sum bound |
| 5.1 | ArithmeticTensorProductFormula §4.4 | open head | yes | (g) relocation, (h) joint convexity, translation |
| 5.1 | ArithmeticTensorProductFormula §4.5 | open head | yes | (i) boundedness, (j) local matrices |
| 5.1 | ArithmeticTensorProductFormula §7.1 | open head | yes | (a) limit, (b) isomorphisms, (c) products |
| 5.2 | ArithmeticTensorProductFormula §2.3 | open head | yes | laws (1)–(6), exact prices |
| 5.2 | ArithmeticTensorProductFormula §3.2 | open head | yes | scores, boxes, expansions |
| 5.2 | ArithmeticTensorProductFormula §4.2 | open head | yes | (d) boxes, (e) products, scalars, shifts |
| 5.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes | coefficient fields, three families, density |
| 5.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head | yes | (c) compatible prices |
| 5.3 | ArithmeticTensorProductFormula §3.3 | open head | yes | scored prices |
| 5.3 | ArithmeticTensorProductFormula §4.3 | open head | yes | (f) direct sums, sum bound |
| 5.3 | ArithmeticTensorProductFormula §5.1 | open head | yes | generators, collapse, wires |
| 5.3 | ArithmeticTensorProductFormula §5.2 | open head | yes | tagged sums |
| 5.3 | ArithmeticTensorProductFormula §5.3 | open head | yes | hub prices, v and t |
| 5.3 | ArithmeticTensorProductFormula §5.4 | open head | yes | (c) laws, tilings, unit, good laws, strip |
| 5.3 | ArithmeticTensorProductFormula §6.2 | open head | yes | rules of comparison |
| 5.3 | ArithmeticTensorProductFormula §7.1 | open head | yes | (a) limit, (b) isomorphisms, (c) products |
| 5.3 | ArithmeticTensorPrices §8.1 | main | yes | soft maxima, shift, homogeneity |
| 5.3 | ArithmeticTensorPrices Layer 8 | main | a whole layer cited for one unit | stands for the added unit 8.6 (C02) |
| 5.3 | OnlineConvexOptimization §3.2 | main | yes | entropic objective, Hedge minimiser |
| 5.4 | ArithmeticTensorProductFormula §4.4 | open head | yes | (g) relocation, (h) joint convexity, translation |
| 5.4 | ArithmeticTensorProductFormula §5.4 | open head | yes | (c) laws, tilings, unit, good laws, strip |
| 5.4 | ArithmeticTensorProductFormula §7.1 | open head | yes | (a) limit, (b) isomorphisms, (c) products |
| 6.1 | ArithmeticTensorProductFormula §5.4 | open head | yes | (c) laws, tilings, unit, good laws, strip |
| 6.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes | (d) thermal families, (e) (AP), (BAP) |
| 6.2 | ArithmeticTensorProductFormula §1.3 | open head | yes | w = V₁, pair values, w(rS) = |r|w(S) |
| 6.2 | ArithmeticTensorProductFormula §3.3 | open head | yes | scored prices |
| 6.2 | ArithmeticTensorProductFormula §4.3 | open head | yes | (f) direct sums, sum bound |
| 6.2 | ArithmeticTensorProductFormula §4.4 | open head | yes | (g) relocation, (h) joint convexity, translation |
| 6.2 | ArithmeticTensorProductFormula §4.5 | open head | yes | (i) boundedness, (j) local matrices |
| 6.2 | ArithmeticTensorProductFormula §5.3 | open head | yes | hub prices, v and t |
| 6.2 | ArithmeticTensorProductFormula §5.4 | open head | yes | (c) laws, tilings, unit, good laws, strip |
| 6.2 | ArithmeticTensorProductFormula §6.2 | open head | yes | rules of comparison |
| 6.2 | ArithmeticTensorProductFormula §7.1 | open head | yes | (a) limit, (b) isomorphisms, (c) products |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes | coefficient fields, three families, density |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head | yes | (c) compatible prices |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes | (d) thermal families, (e) (AP), (BAP) |
| 6.2 | ArithmeticTensorPrices §2.2 | main | yes | weights above a place of ℚ sum to 1 |
| 6.2 | LargeDeviations §6.1 | main | yes | method of types |
| 6.2 | BooleanFunctionAnalysis §1.1 | main | yes | Walsh characters |
| 7.1 | ArithmeticTensorProductFormula §3.3 | open head | yes | scored prices |
| 7.1 | ArithmeticTensorProductFormula §5.1 | open head | yes | generators, collapse, wires |
| 7.1 | ArithmeticTensorProductFormula §5.3 | open head | yes | hub prices, v and t |
| 7.1 | ArithmeticTensorProductFormula §5.4 | open head | yes | (c) laws, tilings, unit, good laws, strip |
| 7.1 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes | coefficient fields, three families, density |
| 7.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes | (d) thermal families, (e) (AP), (BAP) |
| 7.2 | ArithmeticTensorProductFormula §7.3 | open head | yes | (j) collapse |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head | yes | coefficient fields, three families, density |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head | yes | (c) compatible prices |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes | (d) thermal families, (e) (AP), (BAP) |
| 7.3 | ArithmeticTensorProductFormula §1.3 | open head | yes | w = V₁, pair values, w(rS) = |r|w(S) |
| 7.3 | ArithmeticTensorProductFormula §4.1 | open head | yes | (b) atoms, single entries |
| 7.3 | ArithmeticTensorProductFormula §4.2 | open head | yes | (d) boxes, (e) products, scalars, shifts |
| 7.3 | ArithmeticTensorProductFormula §4.3 | open head | yes | (f) direct sums, sum bound |
| 7.3 | ArithmeticTensorProductFormula §4.4 | open head | yes | (g) relocation, (h) joint convexity, translation |
| 7.3 | ArithmeticTensorProductFormula §4.5 | open head | yes | (i) boundedness, (j) local matrices |
| 7.3 | ArithmeticTensorProductFormula §4.6 | open head | yes | the scored price as a limit |
| 7.3 | ArithmeticTensorProductFormula §6.2 | open head | yes | rules of comparison |
| 7.3 | ArithmeticTensorProductFormula §7.1 | open head | yes | (a) limit, (b) isomorphisms, (c) products |
| 7.3 | ArithmeticTensorProductFormula §7.2 | open head | yes | labels, faces |
| 7.3 | ArithmeticTensorProductFormula §7.3 | open head | yes | (j) collapse |
| 7.3 | ArithmeticTensorProductFormula §7.4 | open head | yes | soft maxima at large width |
| 7.3 | ArithmeticTensorProductFormula §7.5 | open head | yes | tagged sums |
| 7.3 | ArithmeticTensorProductFormula §8.1 | open head | yes | fees of products |
| 7.3 | ArithmeticTensorProductFormula §8.2 | open head | yes | fees of partitions |
| 8.2 | ArithmeticTensorProductFormula §2.2 | open head | yes | layouts, local matrices |
| 8.2 | ArithmeticTensorProductFormula §2.3 | open head | yes | laws (1)–(6), exact prices |
| 8.2 | ArithmeticTensorProductFormula §4.3 | open head | yes | (f) direct sums, sum bound |
| 8.2 | ArithmeticTensorProductFormula §4.4 | open head | yes | (g) relocation, (h) joint convexity, translation |
| 8.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head | yes | (d) thermal families, (e) (AP), (BAP) |
| 8.3 | ArithmeticTensorProductFormulaPartIII §16.1 | open head | yes | ACT Theorem A.1 compared |
| 8.3 | ArithmeticTensorProductFormulaPartIII §16.2 | open head | yes | OAI26RHE Theorem 3.27 compared |

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 loading and the flag | plan with b = 1, a command at the bit 1 only; sizes of a display | with the flag M(a, 1) = 1, without it 2; one tick has P/J⁸ + 2k·(P/q)·(2·dT + 1) ≤ 2P/J⁸ bits, times T/H gives ≤ 2E/(H·J⁸) < E/(H·J⁵) rows; grid E/(H·J⁴) × H = E/J⁴ positions | agrees; Machine.lean has rows = E/H/J⁴ and the flag in `runs` | none |
| 1.2 (i)–(iv) | the count of strips; k = 1 | (P/q/T)·n_ex·q = P·(T − T/r^1000) = E − E/r^1000; n = E − E/r^1000 − |Chip|·H; |Chip|·H ≤ (E/J⁴)·O(log₂ E) with log₂ E ≈ h = 2^(10000·M·S) and J⁴ = 2^(4S²), S ≥ g³·M, so it is below E/r^900 − E/r^1000; k = 1: echo = [ρ(−,0) = ρ(+,0)] | agrees with Plant.lean (length_bound) | none |
| 1.3 (i), (ii) | b(v,l) = ¬b(v,l); b(v,l) = b(v,l+δ), δ of order 2; G = 0; φ ≡ 1 | 0 solutions; 2 per orbit; (i) is the scalar statement; Σ_a Π_l 1 = 2^(H·|Γ|) against |coeff| ≤ 2^(6·E·s^400); rows 3·(2 + |R| + dH + bits of j + |Γ| + E/H·s^360) ≤ 10·(E/H)·s^360 ≤ E·s^400/H | agrees; Compile.lean asks |R|, |Γ| and the cost ≤ one budget | none |
| 1.5 the diagonal step (headline) | the precisions and the payment at a scale | summands: b ≤ E/J⁶ bits and the sum over z runs over 2k·E/r^2000 bits, so log₂ of their number ≤ E/r^1000; r⁵·E − r³·E − E/r^1000 ≥ 10·r·E; r·E < 10·r·E for (v); bound E·s^400 + r³·E + E/r^1000 ≤ E·s^500; cost 2k·E − E/r^100 + 8k·E/r^1000 ≤ 2k·E − E/r^500; k = 0: no scale | agrees line by line with Close.lean (samples, observe_two, observe_bound, observe_price, diagonal) | none |
| 2.1 (a′), (a) | k = 0; k = 1 | Large_0 holds vacuously, the meeting finds no scale; (a′) needs k ≥ 1 for (ii) of largeness only | true; Induction.lean (step) takes 2 ≤ k and uses 1 ≤ k at the meeting | none |
| 2.2 (b), (c) (headline) | k = 0, 1, 2; x ↦ (2x₁, 0) | k = 2 the plane; k = 0, 1 by isometries into ℝ²; the wire between 0 and 3 costs 3·log₂ q; the dilation gives 2|a − b|, no flat | true given the classes; Induction.lean (inductionAPI) and Proof.lean (api) as described | R01 on how the classes are cited |
| 2.3 flats on every E (headline) | E = 0; E not complete; V the first axis of ℝ², b = (3, 4); F = {0} | zero price; V finite-dimensional, hence complete, so π_V exists; ‖π_V b‖ = 3 ≤ 5; without the bound, c·(flat of the line) has d = c unbounded; the sets {p : d_p(a,b) = ‖a − b‖} are closed for the product topology and finitely many meet Z | true given 2.2(c): compactness for every D and the change of field are ArithmeticTensorPricesPartII §8.4(c) on any set of sites | none |
| 3.1 (headline, in Lean) | ℚ(√2); ℚ(i); dim E = 1 | two real places, ℂ-family not dense; one complex place, dense; dim E = 1 is covered and (AP) does not ask it | agrees with ArithmeticTensorProductFormulaPartIII §§15.1(a), 15.2(c); the Lean statement has `1 ≤ Module.finrank ℝ E` and density at infinity | none |
| 4.1 (i)–(iii) (in Lean) | A = ℚ, v = \|·\|₃, T = diag(1, 3), two sites at distance 1 | F(T; a·x) = a·log₂(1 + 3^(−1/a)); quotient 0.0177 at a = 1/4, 0.4150 at 1, 0.9921 at 100; limits 0 and 1; bound 1; F(3T) = F(T) − log₂ 3 while F⁺(3T) = F⁺(T) | agrees with ArithmeticTensorPricesPartII §1.3 (0.415, 0.152, 0.0177) | none |
| 4.2 reductions (definitions) | ‖x‖ > 1; trivial norm; the wrong absolute value | x̄ = 0 never enters (1); O = K, κ = K; with \|·\|₂ on (ℚ, \|·\|₃) and T = 2: 0 ≤ −λ·ln 2 fails | definitions exclude the wrong model through the hypothesis of 4.4(i) | N03 |
| 4.3 (i), (ii) | all points at the origin; ℤ → 𝔽₂ at the 3-adic tariff; ρ = 0 | q ≡ 0, limit 0 or −∞; charge\|3\|/a → −∞ with j(3) = 1, no datum; charge(0) = −∞ forces j(0) = 0 | true; the bound of (i) is ArithmeticTensorProductFormula §4.4(g) along a·id divided by a | none |
| 4.4 (i)–(iii) (in Lean) | j∘T = 0; j∘T ≠ 0; \|T_x\| ≤ 1; a scalar c with \|c\| > 1 | −∞ ≤ anything; max\|i(T_x)\| = 1 so the charge is 0 and inf q ≤ q(1); charge ≤ 0 and q(1) ≤ sup q; λ·ln\|c\| > 0 = P↑(c) | true; ReductionAPI.lean has the same clauses and hypotheses | none |
| 5.2 backings | X = Y a point, A = c; A the identity; A = 0 | equality charge\|e(c)\| on both sides; Q(identity) ≥ 0; −∞ on the left | true; (b)(i) uses ‖A‖_C ≤ ‖A‖_op at the maximum norm | none |
| 5.3 the strip (in Lean) | G = [[1,0],[1,1]], H = diag(2,3); O = ∅; D = ∅; B = ∅; all four empty | left ln 12, rows (2,0,0,0), (0,3,0,0), (2,0,2,0) of volume 12; each empty case is the product rule with equality; 0 ≤ 0; the form of ArithmeticTensorProductFormula §5.4(c) is the same sum | agrees with Corner.lean (backed), which treats the three empty cases by the product rule | none |
| 5.4 (d), (e) (headline, in Lean) | r = 1, s = {(1,0)}; factors exchanged | unit = 1 at a nonarchimedean tariff; exchanging g and h gives the rows (B × (I ⊔ O)) ⊔ (D × I), the same set, and the same left side | true; VolAPI.lean asks a full tariff in strip_left only | none |
| 6.2 volumes | d = t = 1; ℚ(i); w ≡ 0 | soft_(1/2)(0, −ln 2) = 0.111572 ≤ 0.346574; in general (d/2)·ln(1 + e^(−2z)) ≤ (d/2)·(ln 2 − z + z²/2) with z = t·ln 2/d; coupons t/2 − t + t²/d; w ≡ 0 forces \|X\| = \|R\| and the bound −(t²/d)·ln\|X\| at \|I\| = 1 | agrees with PF.lean (pf), term by term | none |
| 7.1, 7.2 systems | a scalar c; wire_0; dim Site | t·ln\|c\|_v ≤ 0 for \|c\|_v ≤ 1; 0 − 0 ≤ 0; dim Site = 3 ≥ 2 for (BAP) | agrees with System.lean (System, MatchesMeasure) and Proof.lean (make, systems) | none |
| ArithmeticTensorPrices §8.6 (added unit) | c = c′ = (0,0); c = (1,0), c′ = (0,1); w = 0; c = (0,−∞), c′ = (−∞,0); the last clause | 2 = 2; 3 < 3.169925; 2 ≤ 2.584963; −∞ ≤ 0; with max in place of soft_(w′): 2 > 1; c + c′ = ((w+w′)/w)·c − (w′/w)·soft_w(c) gives soft_w(c) | true for w, w′ ≥ 0; equality case as stated | C01 |
| 8.1–8.4 comparisons | each locator | see "Verified sound" | the manuscripts say what is reported | none |

## Checks run

Dependency check on the README as it stands: `depcheck: 87 roadmaps, 358 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.

Section check on the README as it stands (number signs written out):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (pull request 8033 at a9f7484); BooleanCircuitsAndBitArithmetic (7729 at 9cb6560); ArithmeticTensorProductFormulaPartIII (7833 at 23a8442); ArithmeticTensorPricesPartII (6991 at 571f6d5); ArithmeticTensorProductFormulaPartVI (8020 at 29c6cc1); PlanarPricesInPositiveCharacteristic (7654 at 031ad26); ArithmeticTensorProductFormula (7719 at f8019b2)
    sections: 0 finding(s)

On a copy with the five signs of R01 restored it prints four `UNRESOLVED` lines (ArithmeticTensorProductFormulaPartV §§6.4, 7.3, 10.1 and ArithmeticTensorProductFormulaPartVII §11.1: "no roadmap has that name"), reads Part VIII as well, and the dependency check gives `86 roadmaps, 357 edges, 0 problem(s)`.

Elaboration: `lake env lean` on `packages/ArithmeticTensorProductFormulaPartIX/Suggested.lean` from the content repository ends with exit code 0 and ten warnings, each "declaration uses `sorry`", at the ten theorems; no `set_option`, no sorried definition, no import of another roadmap or package.

## Verified sound

- **Principles.** No route-specific shortcut (4.1, 4.3 and 5.1 are stated at the generality of their homes; 2.3 on every real inner product space); nothing re-planned (the three sections that belong beside another roadmap's are stated here because their homes are open pull requests, and say so); no computational algorithm; no sorried data; no `set_option`.
- **Sources, the seeded sample.** All 15 sampled targets checked at their locators. Formal library: 99 declaration names in 24 files of openai/math at commit 25d68c0, fetched from the authors' repository, and the eleven of Close.lean, all present where cited, among them load_plan and machine (1.1), length_bound, rails_plant, software_plant, plant_local (1.2), slide_cost, Slides, compile (1.3), step, inductionAPI, api (2.1, 2.2), Lower, Upper, ReductionAPI, red_eq (4.2), Quench, rate, quoteLim (4.3), Backing (5.2), backed (5.3), pf (6.2), System, MatchesMeasure, SystemAPI, make, systems (7.1, 7.2); a further 28 cited files exist. The statements read there agree with the README: Close.lean with 1.5 line by line, ReductionAPI.lean with 4.2 and 4.4(i)–(ii), Corner.lean with 5.3, PF.lean with 6.2, System.lean with 7.1. Manuscripts: ATG Definition 5.1 (p. 12), Proposition 5.7 (p. 15), Theorem 5.8 and Corollary 5.9 (p. 16), Corollary 8.5 (p. 33), Section 9 (p. 34), Section 15.4 (pp. 72–73); OAI26RHE Definition 3.1 (p. 113), Theorem 3.5 (p. 114), Definition 3.22 (p. 121), Theorem 3.27 and Definition 3.28 (p. 125), Section 3.2.1.2 (p. 126; its passage on the limits of W(tP)/t at zero and at infinity is on p. 131), Section 3.2.2 (p. 141), Definition 3.53 (p. 175), Section 3.10 (p. 301), Definition 3.151 and Lemma 3.152 (p. 304), Section 4.47 (pp. 462–463); ACT Theorem A.1 (p. 6). Printed page numbers equal the page positions in all three. No locator was flagged by the author as unverified.
- **Duplication.** By object, on main and at the open heads: no Hölder inequality for soft maxima (Tau Ceti's SoftMaximum.lean has bounds only; Mathlib has `Real.inner_le_Lp_mul_Lq_of_nonneg` for sums), no lower or upper reduction of prices, no backing, no strip theorem other than the definition of good laws in ArithmeticTensorProductFormula §5.4(c), which says the theorem is planned for a later part. The definitions the Lean file restates agree, body for body, with those of the Lean files of ArithmeticTensorProductFormula and ArithmeticTensorProductFormulaPartIII (50 shared declarations compared: 41 identical, 9 differing only in the names of binders or bound variables); no declaration shares a fully qualified name with another roadmap's file. None of the ten theorems has a declaration of the same name in the pinned libraries, and their carriers (prices at a tariff, laws, backings, reductions) are defined in neither.
- **Overlap.** No other open pull request changes this roadmap; no cited id is dropped by an open pull request; one id is added twice (C01).
- Overlap check: read ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartVIII, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII and ArithmeticTensorPrices; nothing shared: Part II's Scope leaves flats in dimension at least 3, the diagonal step and reduction to the later parts, the four classes are stated by Part IV and (D) is proved here, the flat-given arithmetic statements are Part III's and the hypothesis-free ones are here, good laws are defined by Part I and the strip theorem is here, each side naming the other.
- **Headline theorems.** From the Summary: the diagonal step (1.5), flats in every dimension (2.2(c), 2.3), the arithmetic statements (3.1), the strip theorem (5.4(d), (e)(i)). Stated in Lean: 3.1, 5.4(d), 5.4(e)(i), with 4.1, 4.4 and 5.3. Named in the module docstring as not statable, with reasons I checked at the pins: 1.5 and 2.1 (no Boolean circuits or derivations in Mathlib or Tau Ceti: no `BoolCircuit`, and `Circuit` in Mathlib is the matroid notion) and 2.2, 2.3 (dual-test prices are declared in no library and not in the Lean file of ArithmeticTensorPricesPartII).
- **Padding.** One-tactic probe on all ten theorems (`rfl`, `simp`, `infer_instance`, `trivial`, `exact?` in turn): none closes. None restates a definition, mirrors a Check or treats a boundary case.
- **Names.** All 93 backticked names the README attributes to this roadmap are declared in the Lean file (the twelve that a text search does not find are namespaced: `Law.isGood_of_arch_eq_false`, `IsLocalPrice.exists_farLimit`, `CoeffFamily.DenseAtInfinity`, and so on). The 51 Mathlib and Tau Ceti names of the README all exist at the pin, opened in their files or elaborated (C03 for the one listed under the wrong library). The four declarations whose section binder `[Field A]` does not appear in the elaborated type (`pad`, `groupAlong`, `placeAlong`, `mapCoeff`) do not need it: coordinate tensors ask no field.
- **The added unit.** `additions/holder-inequality-for-soft-maxima.md` belongs to Layer 8 of ArithmeticTensorPrices (soft maxima are its §8.1), is stated for all widths w, w′ ≥ 0 and families with entries −∞, is in no roadmap or library, takes the next free id on main in the form of the layer's units, carries no record line and no source line, and derives its statement visibly from §8.1 and two Mathlib inequalities. `additions.json` records all four planned statements; the three stated here (1.3, 4.1, 5.1) each say where they belong.
- **Completeness.** Every section has a `*Needs:*` line, a locator line and a Status; every layer has Examples and Dependencies; every Check recomputed is true and tells the object from a wrong variant. `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Downstream use: flats over ℚ in every dimension (2.2(c)), 4 clauses: every k ≥ 0 → 2.2(b) with the isometries of ArithmeticTensorProductFormulaPartIII §2.1(i); dual-test price over ℚ on ℝ^k and its wire pseudometric → ArithmeticTensorPricesPartII §8.4; the plane → ArithmeticTensorPricesPartII §8.4(d); the four classes → 1.5 here, Part VIII §14.2(c) (open head), Part VII §11.1(i) (board package) and Part V §10.1 (board design): the last two providers are not yet roadmaps (R01 and the human reviewers).
- Downstream use: the arithmetic statement (3.1), 5 clauses: number field and places → Tau Ceti `TauCeti.GlobalNumberFields.Place`; exact price → ArithmeticTensorProductFormula §2.3; family dense at infinity → ArithmeticTensorProductFormulaPartIII §1.1; thermal family → its §1.3(d); the flat → 2.2(c). Written and elaborated as `exists_isExactPrice_forall_isThermalFamily`; it needs `[MeasurableSpace E] [BorelSpace E]` for the Gaussian width, a detail of representation.
- Downstream use: the strip theorem (5.4(e)(i)), 4 clauses: nonarchimedean tariff → ArithmeticTensorProductFormula §2.1; law on Site → its §5.4(c); good → its §5.4(c); backings and translation invariance → 5.2(b)(i), 5.3 and its §4.4(h). Written and elaborated as `Law.isGood_of_arch_eq_false`.
- Filed text: 8 sections compared (§§1–8 of board issue 40875, with its scope paragraph and its account of the two additions); departures: none. §2(b) is carried with the hypothesis the filed Status line itself names (the plane of (L) at ℚ); (a′) of 2.1, 2.3, 4.3 as a section, 4.4(iii) and the width-0 case of the Hölder unit are additions, each true by the rows above; the filed citations follow their texts to the ids these now have (Part III §§2.1, 7.2, 14.1, 15.1–15.3, 16.1–16.2; Part IV §§1.1–10.4; PlanarPricesInPositiveCharacteristic §§1.2, 2.4, 4.3; BooleanCircuitsAndBitArithmetic §§1.5, 3.1, 3.2, 8.3, 8.4, 10.1); statuses are as filed.

Source independence: 27 passages compared with 4 sources (20 manuscript locators; the docstrings of Close.lean, Machine.lean, Plant.lean, ReductionAPI.lean, Backing/Defs.lean, System.lean and VolAPI.lean against the README's prose and the Lean file's docstrings), none copied; longest shared runs 8 words, in attributed reports of OAI26RHE Theorem 3.5(1) and Definition 3.28; largest share OAI26lib, 21 of 26 locator lines; contents compared with ATG (its Sections 5–15) and OAI26RHE chapter 3: independent, only Layers 1–2 meet ATG Sections 9–15 and not section by section; OAI26lib is a library of folders with no order of chapters.

Research link: Layers 1–2 close the induction on the dimension of a flat of OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8; Layer 3 is the counterpart of Theorem 3.5 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Both are unrefereed preprints; the line rests on the README and on those texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the OpenAI collection's library (openai/math at 25d68c0, files opened) carries 1.5, 2.2(c), 3.1, 4.4, 5.4 and 7.2. Field: mathematics. Authors: OpenAI; no match with the pull request's author.

## Not verifiable

- HeckeWeil/T/Strip/Teleport.lean (a locator of 5.3): the sources service did not recognise the file as a document; an import line of Cargo.lean shows that it exists. Its contents were not read.
- The proofs beneath the T2 statuses were read only where the table says so (Close.lean in full; the statements of the other files). The README claims no more.
- Parts V and VII were read on the board, not as roadmaps: Part V in the design at the head of its last repair, Part VII in its package at 906c8ef.
- Ownership against open pull requests was checked with the search of the open roadmaps and by reading the suppliers named in the table.
- Automatic checks set aside as false positives: twelve Lean names reported as found nowhere (all are namespaced declarations of the Lean file); the three citations of Parts V and VII reported as found nowhere are true reports and are the subject of R01.

## Source issues

- none

## For the human reviewers

- Sequencing: 2.2(c) takes the classes (B) and, behind (F) and (S), meshes and frames from ArithmeticTensorProductFormulaPartV §§10.1, 6.4, 7.3, a board design whose last review asks for changes and which is in no merge order; Part VII is a board package only.
- Licence: `integers`, `red` and the fields `law_exact`, `law_avg`, `vol_le` of `IsLowerReduction` and `IsUpperReduction` in `Suggested.lean` agree in name and shape with openai/math, lean/OAI/NumberTheory/HeckeWeil/T/ReductionAPI.lean (Apache-2.0).
- Not carried by the formal development: 2.3 (flats on every real inner product space, every field of characteristic 0) is the roadmap's own corollary of 2.2(c); its nearest printed form is ATG Corollary 5.9 (p. 16), unrefereed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c58be535687397f1ae228f669a5726444d7dc096", "job": "REV-PKG-ArithmeticTensorProductFormulaPartIX", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
