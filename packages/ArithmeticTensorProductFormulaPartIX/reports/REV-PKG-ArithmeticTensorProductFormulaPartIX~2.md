<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43518#issuecomment-7983220521 -->
Review (claude) of 0fe475d

Verdict: needs_changes

**Source independence:** 9 passages compared this round with 2 sources (OAI26RHE Theorem 3.5 and Definitions 3.1, 3.22, 3.28 and 3.53 against 8.2 and 8.4; the docstrings of System.lean, API.lean, Goal.lean and Apply/Prob.lean against 2.1, 6.1, 7.1 and 7.3), none shared beyond single standard terms; largest share OAI26lib, 21 of 26 locator lines; contents: the layers are unchanged since the first round, which compared them with ATG Sections 5–15 and OAI26RHE chapter 3 and found them independent; OAI26lib is a library of folders with no order of chapters.

**Research link:** Layers 1–2 close the induction on the dimension of a flat of OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8; Layer 3 is the counterpart of Theorem 3.5 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Both are unrefereed preprints; the line rests on the README and on those texts.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the OpenAI collection's library (openai/math at 25d68c0, files opened) carries 1.5, 2.2(c), 3.1, 4.4, 5.4 and 7.2. Field: mathematics. Authors: OpenAI; no match with the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Three supplier citations of 2.2 name a roadmap that the checks cannot open, and are written in the one spelling in which the checks do not say so

   Re-raised: F01

   Why it matters. 2.2(c), flats over ℚ in every dimension, is a headline, and everything from Layer 3 on rests on it. Its route takes the barrier class (B) from ArithmeticTensorProductFormulaPartV §10.1, and, behind (F) and (S), the meshes of its §6.4(e) and the valid frames of its §7.3(iii). On the `*Needs:*` line of 2.2 (line 219) and in the Dependencies of Layer 2 (line 260) these three are the only supplier citations of the README without a section sign, while the route (lines 206–209), the Status line (223) and the supplier contracts (815–817) write `§6.4(e)`, `§7.3(iii)` and `§10.1`. A reader of the check's result, "0 findings", concludes that every supplier section of 2.2 was found; three were never looked for.

   How I know. I ran the section check on three copies of the README that differ from it in line 219 (and 260) only.

   - With `ArithmeticTensorProductFormulaPartV §6.4`, `§7.3`, `§10.1` on both lines: three lines `UNRESOLVED: … ArithmeticTensorProductFormulaPartV §10.1: no roadmap has that name` (and the same for §6.4 and §7.3), `sections: 3 finding(s)`.
   - With the README as it is: `sections: 0 finding(s)`, and ArithmeticTensorProductFormulaPartV is absent from the list of roadmaps read.
   - With the first of them replaced by `ArithmeticTensorProductFormulaPartVIII 99.9`, unsigned, a section that does not exist in a roadmap that does: `UNRESOLVED: … ArithmeticTensorProductFormulaPartVIII §99.9: not in the README`. So an unsigned id after a known roadmap's name is read; the silence about Part V comes from the missing sign together with the name being unknown, not from the citations being sound.

   The report is true: ArithmeticTensorProductFormulaPartV is not on main, is no open roadmap pull request, and is not in the merge order (which has Parts I–IV and VI–VIII before this one). It exists as a design on the board whose third review asks for changes; at the head of that design, §6.4 "Meshes exist" (e), §7.3 "Valid frames" (iii) and §10.1 "No trip at any scale given a flat" do state what 2.2 uses.

   Why the repair's reason fails. The repair kept the unsigned spelling because the signed one makes the check print three blocking lines, and argued that the content repository's reader gives no false edge from 2.2 to this roadmap's own 7.3. Both are so, and neither makes the citation hold: the three lines are the check doing its work on a supplier that is not there. By the repair's own account that reader shows no edge from 2.2 to Part V either (it lists 1.5 and 2.1 only), so the supplier edge is in no schedule built from these lines. The first round asked for the signs on all five and said that the lines about Part V "state the present situation truthfully"; I ask for the same.

   The smallest change. Write `ArithmeticTensorProductFormulaPartV §§6.4, 7.3 and 10.1` on both lines, as the route and the contracts already do. That makes the README say one thing throughout and lets the check report what is true; it does not by itself give 2.2(c) its supplier, which is why the question of order is also put to the human reviewers below. Two ways lead to a README whose citations all resolve, and which one is taken is not mine to prescribe: this package waits until ArithmeticTensorProductFormulaPartV is a roadmap earlier in the merge order; or the three statements 2.2(c) takes from it are stated here, each in a section of its own that says it belongs in that roadmap, as 1.3, 4.1 and 5.1 already do for their homes (the class (B) itself is stated by ArithmeticTensorProductFormulaPartIV §8.1; what is missing is an owner of its proof that the tree can cite). Tested on the instance: on the copy with the three signs the check names exactly the three sections that no roadmap provides, and nothing else changes (the dependency check gives 0 problems on every copy).

**Summary.** The repair settled five of the seven remarks of the first round and half of its one finding: the citations of Parts VII and VIII on the `*Needs:*` line of 2.2 now carry their signs and resolve at the open heads. The three citations of ArithmeticTensorProductFormulaPartV on the same two lines are still written without a sign, and I hold that half of the finding (R01, P2): with the signs the section check reports all three as citations of a roadmap that does not exist, without them it is silent, and the headline 2.2(c) takes the barrier class from one of them. The mathematics I recomputed stands, the sampled locators hold, the Lean file elaborates with `sorry` as its only warning and no filed statement is altered. There are two small corrections and no format note.

## Repairs of the first round

- **F01 (P2), unsigned supplier citations of 2.2: partly repaired.** Repaired for two of five: lines 219 and 260 now read `ArithmeticTensorProductFormulaPartVII §11.1` and `ArithmeticTensorProductFormulaPartVIII §14.2`, and the section check reads both roadmaps at their open heads and resolves them. Not repaired for three: both lines still read `ArithmeticTensorProductFormulaPartV 6.4; ArithmeticTensorProductFormulaPartV 7.3; ArithmeticTensorProductFormulaPartV 10.1`. See R01.
- **C01, the id 8.6 of the added unit: disputed, and the dispute holds.** ArithmeticTensorPrices on main ends its Layer 8 at `### 8.5 Geometric prices`, so 8.6 is the next free id there, which is the id a unit must carry. The collision with roadmap pull request 7719 is real and is settled when the unit is applied; it stays one remark (C01 below), with nothing for the author to change now.
- **C02, the whole of Layer 8 cited on the `*Needs:*` line of 5.3: repaired differently.** Line 480 now reads "ArithmeticTensorPrices Layer 8 (Hölder's inequality for soft maxima, the section this roadmap adds at the end of that layer)". The unit is not on main, so its id cannot resolve on that line yet; the line names the one section used, in words, and the Dependencies of Layer 5 name it by id.
- **C03, `Matrix.kroneckerPi` under the wrong library: repaired.** "From Tau Ceti" now lists "`Matrix.kroneckerPi` (TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean)"; the declaration is `def kroneckerPi` in that file, namespace `Matrix`, and Mathlib at the pin has none.
- **N01, "this roadmap adds": repaired.** The bullet now reads "The sections and clauses that the other parts do not cite, 1.1–1.4, 2.1(a′), 2.3, 4.1, 4.3, 4.4(iii) and 5.1, carry labels not otherwise used in their layer."
- **N02, the manifest's locator for OAI26lib: repaired.** It now names Stamp, the folders Diag, Euc, Press, Speed and Deploy, ExtendedRiemannHypothesis/Price/Tangent.lean and Residue.lean, BSD/RADCOM/Join/Part03.lean and BSD/RADCOM/C02/Sep/CrossUpper.lean. I opened Tangent.lean, Part03.lean and CrossUpper.lean at commit 25d68c0: each is a Lean module with the declarations the README names.
- **N03, a Check that refutes 4.4(i) without its hypothesis: repaired**, with one clause missing (C02 below).
- **The question on E-flats over a general field: answered.** The design of GaussianModelsFromPlanarPrices on the board (accepted) defines, in its 3.1, an E-flat over K as a tensor valuation over K on a real inner product space E with pair distance ‖p − q‖, and its 3.1(a) identifies them with ln 2 times the price systems over K on E with the distance of E; the Conventions of ArithmeticTensorProductFormulaPartIII ("The word flat") give the passage from a dual-test price. The bullet says what these support.

## C01 — The id 8.6 of the added section is also the id of another section at the head of roadmap pull request 7719

The unit `additions/holder-inequality-for-soft-maxima.md` carries 8.6, the next free id of Layer 8 of ArithmeticTensorPrices on main, and the README cites it as ArithmeticTensorPrices §8.6 (lines 32, 468, 519, 744, 853). Roadmap pull request 7719 (ArithmeticTensorProductFormula, a supplier of this roadmap) adds `8.6` archimedean local prices and `8.7` to the same layer; its README cites "the archimedean local prices of ArithmeticTensorPrices §8.6" (its Conventions and its 2.5). The second to merge renumbers its addition and its citations: here the unit becomes §8.8 and the five citations follow it. Nothing is to be changed in the package before then. The lead that §8.6 is defined "only by an open revision" is this same collision: the section cited here is this package's own unit, not that pull request's.

## C02 — The sharpened Check of 4.4 concludes that no lower reduction exists without naming a price at the tariff

In the first Check of 4.4 (line 398) the computation is right: on (ℚ, |·|₃) with a tariff of scale λ whose absolute value is |·|₂, the scalar T = 2 at one point has ‖2‖₃ = 1 and 2̄ ≠ 0, an exact price at the cold tariff gives the nonzero scalar 2̄ the value 0, and P(2) = λ·ln|2|₂ = −λ·ln 2 ≈ −0.693·λ, so clause (1) of 4.2(a) fails for every price P at C. The conclusion "no lower reduction of C exists" needs one such P on Site: a lower reduction is a pair of maps defined on the prices and laws at C, and if there were none, the empty maps would satisfy every clause. The Check names no price. One clause repairs it: say which statement supplies a price on Site at this tariff (the thermal family of 3.1 for K = ℚ gives prices at the place 2 over ℚ₂ at scale λ; I did not check that their restriction to tensors over ℚ satisfies the laws at the tariff on ℚ, so I leave the choice of the witness to the author), or word the conclusion as "clause (1) fails at every price at C".

## Supplier citations

Every item of the two `*Needs:*` lines the repair changed that cites another roadmap, read now: "main" is the roadmap repository's main branch, "open head" the head of the roadmap's open pull request, "board design" the design of ArithmeticTensorProductFormulaPartV at the head of its board pull request.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes | "Flats and their pull-backs", (i) isometries |
| 2.2 | ArithmeticTensorProductFormulaPartIII §7.2 | open head | yes | "Anchors from flats", (b) |
| 2.2 | ArithmeticTensorProductFormulaPartIII §14.1 | open head | yes | "Thermal families from an anchor" |
| 2.2 | ArithmeticTensorPricesPartII §8.4 | open head | yes | (c) change of field, (d) the plane |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.4 | open head | yes | "The inputs at m" |
| 2.2 | ArithmeticTensorProductFormulaPartIV §1.2 | open head | yes | "Largeness" |
| 2.2 | ArithmeticTensorProductFormulaPartIV §8.1 | open head | yes | "The four classes" |
| 2.2 | ArithmeticTensorProductFormulaPartIV §9.4 | open head | yes | "Exact deployment" |
| 2.2 | ArithmeticTensorProductFormulaPartIV §10.4 | open head | yes | "The stamp class holds"; the class itself is its §10.3 |
| 2.2 | ArithmeticTensorProductFormulaPartV 6.4 (no sign) | board design only | yes: (e), meshes for the wire pseudometrics over ℚ where no flat on ℝ^k | no roadmap of that name: R01 |
| 2.2 | ArithmeticTensorProductFormulaPartV 7.3 (no sign) | board design only | yes: (iii), η-valid frames where no flat on ℝ^(k+1) | R01 |
| 2.2 | ArithmeticTensorProductFormulaPartV 10.1 (no sign) | board design only | yes: no trip at any scale of dimension k given (F_k), k ≥ 2 not used | R01 |
| 2.2 | ArithmeticTensorProductFormulaPartVI §3.8 | open head | yes | "Sound moves and strategies", (f) |
| 2.2 | ArithmeticTensorProductFormulaPartVI §7.4 | open head | yes | "Strategies from meshes" |
| 2.2 | ArithmeticTensorProductFormulaPartVII §11.1 | open head | yes | (i): for k ≥ 1 with no flat over ℚ on ℝ^(k+1), Feedback at all large scales, given the strategy, stamp and deployment classes |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §14.2 | open head | yes | (c): for k ≥ 2, if (F_(k+1)) fails, Speed at all large scales, given the box class |
| 4.1 | ArithmeticTensorPrices §8.1 | main | yes | "Soft maxima": soft_(λw)(λc) = λ·soft_w(c) for λ > 0, the law the far-end direct-sum limit uses |
| 4.1 | ArithmeticTensorPrices §8.4 | main | yes | "Width functions and local prices": a local price for v at a width on any site set, so on E at V₁ |
| 4.1 | ArithmeticTensorPrices §9.1 | main | yes | a nonzero tensor with all legs at one site has value log₂ max_x v(T_x); for v^λ this is λ·log₂ max_y v(T_y) |
| 4.1 | ArithmeticTensorPrices §9.2 | main | yes | (c): moving a leg of dimension q from a to b costs at most W({a, b})·log₂ q, in either direction |
| 4.3 | ArithmeticTensorPrices §8.1 | main | yes | the same homogeneity of soft maxima, for the direct-sum law of the limit price |
| 5.3 | ArithmeticTensorProductFormula §§3.3, 4.3, 5.1, 5.2, 5.3, 5.4, 6.2, 7.1 | open head | yes | eight headings found: scored prices; sums and copies; generators; tagged sums; hub prices; laws, tilings and good laws; rules of comparison; the limit, determinants, shifts and products |
| 5.3 | ArithmeticTensorPrices §8.1 | main | yes | bounds, shift law, monotonicity, homogeneity |
| 5.3 | ArithmeticTensorPrices Layer 8 (the added Hölder section) | main, with the unit of this package | yes | the unit derives its statement from §8.1; id 8.6, see C01 |
| 5.3 | OnlineConvexOptimization §3.2 | main | yes | "The entropic regularizer and Hedge" |
| 6.2 | ArithmeticTensorPrices §2.2 | main | yes | "Independence of the field": Σ_(w above v) n_w = n_v, so the weights above one place of ℚ sum to 1 |
| 6.2 | LargeDeviations §6.1 | main | yes | "Finite alphabets": the method of types bounds a type class; the count of at most (n + 2)^\|α\| types stands in that section's proof route |
| 6.2 | BooleanFunctionAnalysis §1.1 | main | yes | "Walsh characters": the sign (−1)^((x₁+x₂)·x₃) is the character of the bit x₃ taken at x₁ + x₂; only the definition and its values ±1 are used |

## Adversarial table

Rows for the passages the repair changed, the sampled targets, the headlines and the sections the first round summarised without values (1.4, 5.1, 6.1, 7.3, 8.2, 8.4).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.4 Check, norm hypothesis (changed) | (ℚ, \|·\|₃), tariff with \|·\|₂, T = 2; control with \|·\|₃; T = 3 | ‖2‖₃ = 1, 2̄ ≠ 0, P↓(2̄) = 0, P(2) = −0.693·λ: 0 ≤ −0.693·λ false; control: P(2) = λ·ln\|2\|₃ = 0, 0 ≤ 0; T = 3: 3̄ = 0, left side −∞, clause holds | clause (1) fails at every price; "no lower reduction" needs a price | C02 |
| 2.2 Needs, Parts VII and VIII (changed) | the two sections at their heads | Part VII §11.1(i) asks k ≥ 1, (F) is asked for k ≥ 1; Part VIII §14.2(c) asks k ≥ 2, (S) is asked for k ≥ 2 | hypotheses cover the use | none |
| 2.2 Needs, Part V (unchanged) | three copies of line 219 | signed: 3 unresolved; as written: 0 and Part V not read; unsigned id of a known roadmap: read and unresolved | the spelling hides a true report | R01 |
| 5.3 Needs, the added unit (changed) | c = c′ = (0, 0); c = (1, 0), c′ = (0, 1); w = 0, w′ = 1; c = (0, −∞), c′ = (−∞, 0); the normalised c′ | 2 = 2; 3 < 3.169925; 2 ≤ 2.584963; −∞ ≤ 0; c + c′ = ((w+w′)/w)·c − (w′/w)·soft_w(c), so soft_(w+w′)(c + c′) = soft_w(c) by homogeneity and the shift law, both in §8.1 on main | true; rests on §8.1 as it is on main | C01 |
| Downstream bullet on E-flats (changed) | E = 0; K′ = ℚ | zero valuation, pair distance 0; 2.2(c) is the case over ℚ | agrees with the design's 3.1 and 3.1(a) | none |
| 1.1 loading (sampled) | plan with one bit, a command at 1 only | with the flag M(a, 1) = 1, without it 2; grid E/(H·J⁴) rows × H lanes = E/J⁴ positions | agrees; Machine.lean has rows, runs, machine, load_plan | none |
| 1.4 the test network | fast function with no instruction; exponents e, e + 1 | ω_f = 0, M(·, 0) = 0, g = ε; ratio 2^(e+1)/2^e = 2; in step 4 the echo enters at j = 0 with weight 2⁰ = 1 | consistent with 1.1 and 1.2(iv) | none |
| 1.5 the diagonal step (headline, sampled) | r = 2, the worst case; k < r | r⁵ − r³ = 24 ≥ 10·r = 20; 1/r^500 + 8k/r^1000 ≤ 2/r^500 ≤ 1/r^100, so 2k·E − E/r^100 + 8k·E/r^1000 ≤ 2k·E − E/r^500 | agrees with Close.lean (diagonal, diagonalAPI) | none |
| 2.1 (a′), (a) (sampled) | k = 0, 1, 2 | library: speed, diagonal, barrier ask 2 ≤ k, feedback 1 ≤ k; step takes 2 ≤ k and uses 1 ≤ k for the scale; Large_0 vacuous | as the README says | none |
| 2.2 (b), (c) (headline, sampled) | k = 0, 1 | x ↦ 0 and x ↦ (x₁, 0) preserve distances; wire between 0 and 3 costs 3·log₂ q; inductionAPI calls the plane at ℚ once | (b) agrees with Induction.lean; (c) needs (B): R01 | R01 |
| 2.3 (headline, sampled) | V the first axis of ℝ², b = (3, 4); E = 0 | ‖π_V b‖ = 3 ≤ 5; `Submodule.starProjection_norm_le` gives norm ≤ 1; zero price | true given 2.2(c) | none |
| 3.1 (headline) | ℚ(√2), ℚ(i), dim E = 1 | two real places, ℂ-family not dense; one complex place; the Lean statement asks dim E ≥ 1 | agrees with Arithmetic.lean (arithmetic, extended) | none |
| 4.1 (sampled) | ℚ, \|·\|₃, T = diag(1, 3), distance 1 | log₂(1 + 3^(−1/a)) = 0.0177, 0.4150, 0.9921 at a = 1/4, 1, 100; far-end bound: 0.415 ≤ 1 + log₂ 1; for 3T: −1.170 ≤ 1 − 1.585 | true | none |
| 4.2 (sampled) | ‖x‖ > 1; trivial norm | x̄ = 0 excluded by ‖T_x‖ ≤ 1; O = K, κ = K | agrees with ReductionAPI.lean (Lower, Upper, red, red_eq) | none |
| 5.1 | ℝ with the flag on; T = 3·e₁; T = (3, 4) | not full; ‖T‖ = 3 for both norms; 5 against 4 | the atom formula is the one clause reading the ℓ² norm | none |
| 5.2 (sampled) | X = Y a point, A = c | P(c·T) = charge\|e(c)\| + P(T), Q(c) = 0: equality | agrees with Backing/Defs.lean and Make.lean (backing_nonarch) | none |
| 5.4 (d), (e) (headline, sampled) | G = [[1,0],[1,1]], H = diag(2, 3); r = 1, s = {(1, 0)} | left 0 + 0 + ln 6 + ln 2 = ln 12; rows (2,0,0,0), (0,3,0,0), (2,0,2,0) have volume 2·3·2 = 12; unit = 1 + 3·0 = 1 | consistent; CrossUpper.lean uses good_of_nonarch, the clause (e)(i) | none |
| 6.1 (sampled) | point mass at P₀; constants | average f(P₀); constants are bounded and integrable, so they dominate the bounded functions, the hypothesis of `riesz_extension` | agrees with Apply/Prob.lean (space, start, cone, the extension) | none |
| 7.1, 7.2 (sampled) | scalar c with \|c\|_v ≤ 1; wire_0; Site | t·ln\|c\|_v ≤ 0; 0 − 0 ≤ 0; dim Site = 3 ≥ 2 | fields of System.lean read: good, upper_score_fin, upper_fin, upper_inf, pf | none |
| 7.3 (sampled) | the bundle's parents | nine clauses, nine parents of the class API (Target, System, Width, Score, Gets, Vol, Strip, Reduction, Fee); the files of Join take six: Target, Width, Score, Gets, Vol, Strip | as the README says | none |
| 8.2 (sampled) | clause (3) of Theorem 3.5 | weights n_v, average E, bound t⁻¹·Σ n_σ·ln‖σT‖₂; scale 1/t | the README's account is accurate and in its own words | none |
| 8.4 (sampled) | Definitions 3.28, 3.53, 3.22 | limit of P(T; r·x)/r as r ↓ 0, lift-independent, ≤ P; ultrafilters in the pressure system | accurate | none |

## Checks run

Dependency check on the README as it stands: `depcheck: 86 roadmaps, 364 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.

Section check on the README as it stands (number signs of pull requests written out):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (8033 at a9f7484); BooleanCircuitsAndBitArithmetic (7729 at 9cb6560); ArithmeticTensorProductFormulaPartIII (7833 at 23a8442); ArithmeticTensorPricesPartII (6991 at 571f6d5); ArithmeticTensorProductFormulaPartVI (8020 at 29c6cc1); ArithmeticTensorProductFormulaPartVII (8104 at bb06fbe); ArithmeticTensorProductFormulaPartVIII (8092 at e7bb34d); PlanarPricesInPositiveCharacteristic (7654 at 031ad26); ArithmeticTensorProductFormula (7719 at f8019b2)
    sections: 0 finding(s)

On the copy with the three signs of R01 it prints the three `UNRESOLVED` lines quoted there.

Elaboration: `lake env lean` on `packages/ArithmeticTensorProductFormulaPartIX/Suggested.lean` from the content repository ends with exit code 0 and ten warnings, each "declaration uses `sorry`", at the ten theorems. The file is unchanged since the first round.

## Verified sound

- **Principles.** No shortcut special to a route, nothing re-planned, no algorithm, no sorried data, no `set_option`; no machine path in any file.
- **Sources, the seeded sample.** All 15 sampled targets checked at their locators, at commit 25d68c0 of the library: Machine.lean (11 names) and Program.lean (3) for 1.1; Close.lean, Goal.lean (3 classes) and TripSpec.lean (8) for 1.5; Induction.lean (step, inductionAPI), Scale.lean (4), Press/FeedbackAPI.lean and TensorPrice/Basic.lean (Laws, with its field plane for every number field) for 2.1 and 2.2; Spec.lean, Proof.lean, Barrier.lean, Exact/Laws.lean for 2.2; Arith/Local/Basic.lean, Cool/Slope.lean (8), Cool/Far.lean (5) and Price/Tangent.lean for 4.1; ReductionAPI.lean (8) for 4.2; Backing/Defs.lean and Make.lean for 5.2; Strip.lean, VolAPI.lean, Compare.lean for 5.4; Apply/Prob.lean and Transfer.lean for 6.1; System.lean (5) and Proof.lean (make, systems, api) for 7.1 and 7.2; API.lean, Join/Part02.lean, Part03.lean and CrossUpper.lean for 7.3. OAI26RHE: Definition 3.1 (p. 113), Theorem 3.5 (p. 114), Definition 3.22 (p. 121), Definition 3.28 (p. 125), Section 3.2.1.2 (p. 126), Definition 3.53 (p. 175), Definition 3.151 and Lemma 3.152 (p. 304), each on the page named. 2.3 has no locator and claims none. No locator was flagged by the author as unverified.
- **Library names.** Opened at the pin: `Matrix.kroneckerPi` (TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean), `TauCeti.softMaximum` (TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean), `Submodule.starProjection_norm_le` and `Submodule.HasOrthogonalProjection.ofCompleteSpace` (Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean), `FiniteDimensional.completeSpace` (Mathlib/Topology/Algebra/Module/FiniteDimension.lean), `IsCompact.inter_iInter_nonempty` (Mathlib/Topology/Compactness/Compact.lean), `ConvexOn.monotoneOn_slope_gt` (Mathlib/Analysis/Convex/Deriv.lean), `Real.cosh_le_exp_half_sq` (Mathlib/Analysis/SpecialFunctions/Trigonometric/Series.lean), `riesz_extension` (Mathlib/Analysis/Convex/Cone/Extension.lean), `MeasureTheory.Measure.support_mem_ae_of_regular` (Mathlib/MeasureTheory/Measure/Support.lean), `NormedField.valuation` (Mathlib/Topology/Algebra/Valued/NormedValued.lean), `Real.inner_le_Lp_mul_Lq_of_nonneg` and `Real.young_inequality_eq_iff_of_nonneg` (Mathlib/Analysis/MeanInequalities.lean). For the other names I rely on the first round, the file being unchanged.
- **Duplication.** Nothing the repair added restates a library or roadmap statement. Layer 8 of ArithmeticTensorPrices on main has §§8.1–8.5 and no Hölder inequality; §8.1 has the bounds, the shift law, monotonicity, homogeneity, associativity and the mean bound.
- **Overlap.** No other open pull request changes this roadmap; no cited id is dropped by one; one id is added twice (C01).
- Overlap check: read ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartVIII, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartVII and ArithmeticTensorPrices; nothing shared: the four classes are stated by Part IV §8.1 and (D) is proved here; (F) is proved by Part VII §11.1 and (S) by Part VIII §14.2, each naming this part for the induction; the stamp class is Part IV's; good laws are defined by Part I §5.4 and the strip theorem is here.
- **Headline theorems.** The diagonal step (1.5), flats in every dimension (2.2(c), 2.3), the arithmetic statements (3.1), the strip theorem (5.4(d), (e)(i)). In Lean: 3.1, 5.4(d), 5.4(e)(i), with 4.1, 4.4 and 5.3. The module docstring names 1.5, 2.1, 2.2 and 2.3 as not statable, for reasons that still hold: no derivations over a Boolean basis and no dual-test prices at the pins.
- **Padding.** One-tactic probe on all ten theorems, on a copy (`rfl`, `trivial`, `infer_instance`, `simp`, and `simp` after the constructor, in turn): each of the ten ends with unsolved goals; none closes. None restates a definition or mirrors a Check.
- **The added unit.** Unchanged; its five Checks recomputed (table). It carries no record line, no source line and no gap, and `additions.json` has a record for each of the four planned statements.
- **Completeness.** Every section has a `*Needs:*` line; `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Downstream use: flats over ℚ in every dimension (2.2(c)), 4 clauses: every k ≥ 0 → 2.2(b) with ArithmeticTensorProductFormulaPartIII §2.1(i); dual-test price and wire pseudometric → ArithmeticTensorPricesPartII §8.4; the plane → ArithmeticTensorPricesPartII §8.4(d); the four classes → 1.5 here, ArithmeticTensorProductFormulaPartVII §11.1(i) and ArithmeticTensorProductFormulaPartVIII §14.2(c) at their open heads, and for (B) no roadmap the tree can cite (R01).
- Downstream use: the arithmetic statement (3.1), 5 clauses: number field and places → Tau Ceti `TauCeti.GlobalNumberFields.Place`; exact price → ArithmeticTensorProductFormula §2.3; family dense at infinity → ArithmeticTensorProductFormulaPartIII §1.1; thermal family → its §1.3(d); the flat → 2.2(c). Stated in Lean as `exists_isExactPrice_forall_isThermalFamily`.
- Downstream use: the strip theorem (5.4(e)(i)), 4 clauses: nonarchimedean tariff → ArithmeticTensorProductFormula §2.1; law on Site → its §5.4(c); good → its §5.4(c); backings and translation invariance → 5.2(b)(i), 5.3 and its §4.4(h). Stated in Lean as `Law.isGood_of_arch_eq_false`.
- Filed text: 8 sections compared (§§1–8 of board issue 40875; the three the repair touched, §§2, 4 and 5, read again line against line, the others unchanged since the first round's comparison); departures: none. The filed `Needs` of §2 names "Part V §10" itself, so the citation of R01 is carried as filed; the finding is about a supplier the checks cannot open, not about fidelity.

Source independence: 9 passages compared this round with 2 sources (OAI26RHE Theorem 3.5 and Definitions 3.1, 3.22, 3.28 and 3.53 against 8.2 and 8.4; the docstrings of System.lean, API.lean, Goal.lean and Apply/Prob.lean against 2.1, 6.1, 7.1 and 7.3), none shared beyond single standard terms; largest share OAI26lib, 21 of 26 locator lines; contents: the layers are unchanged since the first round, which compared them with ATG Sections 5–15 and OAI26RHE chapter 3 and found them independent; OAI26lib is a library of folders with no order of chapters.

Research link: Layers 1–2 close the induction on the dimension of a flat of OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8; Layer 3 is the counterpart of Theorem 3.5 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Both are unrefereed preprints; the line rests on the README and on those texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the OpenAI collection's library (openai/math at 25d68c0, files opened) carries 1.5, 2.2(c), 3.1, 4.4, 5.4 and 7.2. Field: mathematics. Authors: OpenAI; no match with the pull request's author.

## Not verifiable

- OAI26RHE Section 3.10 (p. 301) and Section 4.47 (pp. 462–463): I found the pages and the statements on them (Definition 3.151, Lemma 3.152; the use of Lemma 3.152 on p. 463) but not the section headings by their numbers in the extraction.
- The claim of 8.4 that chapter 3 of OAI26RHE has no backing, no Walsh matrix and no far-end limit is a negative over 200 pages; the first round searched for it, and I did not repeat the search.
- ArithmeticTensorProductFormulaPartV was read as a design on the board, not as a roadmap.
- The proofs beneath the T2 statuses were read at the statements and the declarations named above only. The README claims no more.
- Ownership against open pull requests was checked with the search of the open roadmaps and by reading the suppliers of the table.
- Automatic checks set aside as false positives: twelve Lean names reported as found nowhere (all are namespaced declarations of the Lean file); the report that ArithmeticTensorPrices §8.6 is defined only by an open revision (the section cited is this package's own unit: C01). The report that ArithmeticTensorProductFormulaPartV §6.4 is found nowhere is true and is the subject of R01.

## Source issues

- none

## For the human reviewers

- Order: 2.2(c) takes the barrier class from ArithmeticTensorProductFormulaPartV §10.1, and meshes and frames from its §§6.4 and 7.3. That roadmap is a design on the board (third review: changes requested), in no merge order; README lines 219 and 260.
- Licence: `integers`, `red` and the fields `law_exact`, `law_avg`, `vol_le` of `IsLowerReduction` and `IsUpperReduction` in `Suggested.lean` agree in name and shape with openai/math, lean/OAI/NumberTheory/HeckeWeil/T/ReductionAPI.lean (Apache-2.0).
- Not carried by the formal development: 2.3 (flats on every real inner product space, every field of characteristic 0) is the roadmap's own corollary of 2.2(c); its nearest printed form is ATG Corollary 5.9 (p. 16), unrefereed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0fe475d9f1de883314cd5bcc9819fab48747b356", "job": "REV-PKG-ArithmeticTensorProductFormulaPartIX~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
