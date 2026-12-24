# Review of ArithmeticTensorProductFormulaPartVII (pull request #8104 at cec56e3)
**Verdict:** accepted

**Summary.** Accepted, with no finding. The roadmap folder is unchanged since the head the previous review read (bb06fbe), and the title and description, read in full against this head, now say what the change is: both small corrections of the previous review are repaired and nothing in them is contradicted by the files. Two format notes are carried over, neither blocking; nothing is left for a human to decide.

## N01 — Several letters, and the word "slot", each name two objects, but the Conventions record the double use only of H and of lo/hi.

The letter k is the scale's dimension in 1.4 and 10.4 but the pack size in Layers 4–8; s is a stage or a stock (1.3, 8.1) and the scale's s (s^400 in 3.1); p is the scale's p and a price in the route of 4.2; r is the scale's r, a report (2.4) and the exponent of (M) (11.2); a "slot" is a slot of keys (1.2) and a slot of 𝔽₂^k in a layout (4.1). A line in the Conventions, as for H, would help. Carried from the previous review; the folder has not changed.

## N02 — The route of 8.2 runs clause for clause beside the library's one-sentence comment on the same proof.

The route of 8.2 says which job forces which data, in three clauses; the comment above the declaration `correct` in OAI26lib Pr/Layer.lean has the same three clauses in the same order. The order is the proof's own and the longest run of shared consecutive words is two, so this is not a copied passage. It would read as the roadmap's own if it said what each job checks, for example: "The summary is the only report the survey jobs accept (7.5), and it fixes the pattern. Given the pattern, the cashier jobs accept only a box file of valid tickets with its invoice, and the builder jobs only the cell file and the returns built from that box file." Carried from the previous review.

## Previous findings

The previous report had no finding (no R01); its other remarks are accounted for here.

- C01 — repaired: the description now says "`Suggested.lean` declares nothing", and names the supplier's Lean change: "the inductive type `ValuedDecisionTree`, five definitions, and four theorems stated with `sorry`", plus the two docstring lines.
- C02 — repaired: "This part completes the press … and proves the feedback class. … The feedback class is one input of that induction, and this part serves the three goals through that roadmap."
- N01 — not repaired: the Conventions are unchanged; written again above.
- N02 — not repaired: the route of 8.2 is unchanged; written again above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| DecisionTreeComplexity §1.5, the statement the changed docstring names (cited by 2.1, 2.2) | tree v, then on false v again, then on true w; two levels on distinct variables; a leaf | depth 3, costs 1 (v true) and 2 (v false): largest 2; positions below depth 2: 1 + 2 = 3 < 4; leaf: 1 < 2, and 0 < 1 below depth 0 | Checks true; (b) holds | none |
| Changed docstring lines of DecisionTreeComplexity's `Suggested.lean` | names of §1.5 against the declarations after the namespace | §1.5 names 1 type, 5 definitions, 4 theorems; the file declares the same 10, after `end`; diff against the base: 71 lines added, 0 removed | sentence true | none |
| Description: supplier addition | diff of the supplier's folder against the base | README: one hunk, 63 lines, all inside the new §1.5 at the end of Layer 1; Lean: 10 declarations and 2 docstring lines | as described | none |
| Description: feedback class, both forms | README Summary and 11.1, 11.2 | k ≥ 1, no flat on ℝ^(k+1), precision 10·r·E, large scales of dimension k; (M) with stamp and deployment classes, every dimension | agrees | none |

The rows of the previous review for the roadmap's own statements stand as in that review, of `bb06fbe`: the folder did not change.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | DecisionTreeComplexity §1.5 | yes (this pull request) | yes: trees with values in any set, value and cost, (a) grafting | supplier's Lean docstring changed; §1.5 itself unchanged |
| 2.2 | DecisionTreeComplexity §1.5 | yes (this pull request) | yes: (b) fewer than 2^n subtrees below depth n, (c) the run through a pool | same |

Overlap check: read ArithmeticTensorProductFormulaPartVI, ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartVIII, CommunicationComplexity, ComparisonSortingAndSelection, PortfolioTheory; nothing shared. The overlap facts list no pull request that changes this roadmap, no cited id that is dropped and no id added twice; ownership is as the previous review found it.

- Changes since `bb06fbe`: 0 lines in the folder; outside it, 2 lines added to the module docstring of `TauCetiRoadmap/DecisionTreeComplexity/Suggested.lean`, part of the supplier addition; nothing else outside the two folders.
- Supplier heads: ArithmeticTensorProductFormulaPartVI moved from 29c6cc1 to e79641c with no change in its folder (diff empty); ArithmeticTensorProductFormulaPartIV (a9f7484), BooleanCircuitsAndBitArithmetic (9cb6560), ArithmeticTensorPricesPartII (571f6d5) and ArithmeticTensorProductFormulaPartIII (23a8442) are at the heads the previous review read, so its 136 citation rows stand.
- Title and description: every sentence of the prose and of the summary block read against the README's Summary, 11.1–11.3, the Lean file and the diff of both folders; the review and red-team round counts (3 and 2) agree with the board's reports; no sentence contradicted, no change left unstated.
- Automatic checks, rerun: every check passed; the dependency check prints `depcheck: 117 roadmaps, 537 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s) against b475b9e13469`.
- Elaboration: `Suggested.lean` elaborates with no output (it declares nothing); DecisionTreeComplexity's `Suggested.lean` with 21 `sorry` warnings and nothing else.
- Filed text: 0 sections compared anew (no passage of the roadmap changed; the 12 sections stand as compared at `bb06fbe`, board issue 40869); departures: none.

Source independence: changed passages only: no passage of the folder changed, so none was compared anew; the previous comparison (47 passages with 3 sources, none shared; largest share OAI26lib, 42 of 44 Locators lines; contents independent) stands, and no layer was added, removed or reordered.

Research link: Layers 9–11 prove the feedback class (F) of the induction on the dimension in OpenAI's arithmetic tensor geometry programme, the counterpart of ATG Lemma 10.1 (p. 39) and OAI26 Theorem 13.1 (p. 63); ArithmeticTensorProductFormulaPartIX uses it for flats over ℚ in every dimension toward the family's end goals (README Summary; ATG pp. 37–39).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): OAI26lib (openai/math, unrefereed) carries 1.4, 8.5, 10.4 and 11.1 as declarations and 9.3, 9.5, 10.5 and 11.2 as steps of those proofs with the strategy as data; field: mathematics; sources' author OpenAI, no match with CBirkbeck; serves the family's induction on the dimension.

## Not verifiable

- The sources were not opened again: no passage of the folder changed, and the locators stand as checked at `bb06fbe`.
- ArithmeticTensorProductFormulaPartV's sections named in prose (11.2, 11.3, the scope list) were not resolved again; they are not needs of any section.

## Source issues

- none

## For the human reviewers

- none
