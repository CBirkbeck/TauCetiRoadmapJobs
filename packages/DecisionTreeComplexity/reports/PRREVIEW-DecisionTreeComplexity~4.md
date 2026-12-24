# Review of DecisionTreeComplexity (pull request #8104 at cec56e3)
**Verdict:** accepted

**Summary.** An incremental re-review of the two lines added since `bb06fbe`: a sentence in the module docstring of `Suggested.lean` saying that the declarations at the end of the file state the targets of §1.5, interface statements for other roadmaps rather than headline theorems. The sentence is true of the file at this head and repairs the previous review's first small correction; the pull request's title and description agree with the head. Accepted with no finding: two small corrections on untouched text, for a separate pull request, and one format note, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — Untouched text: Scope and ownership (README lines 608 and 610) calls two roadmaps on main "open"

PolynomialInterpolationAndBestApproximation and BooleanFunctionAnalysis are each described as "(an open roadmap, not on main)". Both folders are on `main`. Dropping the two parentheses makes the lines true. For a separate pull request; the change does not affect these lines.

## C02 — Untouched text: the items of 1.1–1.4, 2.1 and 2.2 do not name the Tau Ceti declarations that realise them

The pinned Tau Ceti declares `TauCeti.DecisionTree` with `eval` and `depth` and `TauCeti.decisionTreeDepth` (TauCeti/Combinatorics/DecisionTree/Basic.lean), the certificate, sensitivity and block-sensitivity measures with the three theorems of the chain (DecisionTree/Sensitivity.lean), `TauCeti.existsUnique_exactlyRepresents` and `TauCeti.totalDegree_eq_exactDegree` (BooleanFunction/Degree.lean) and `TauCeti.exactDegree_le_decisionTreeDepth` (DecisionTree/Degree.lean). No item of the README carries an `*In Tau Ceti:*` line, and `Suggested.lean` still states these results with `sorry`. For a separate pull request: each item keeps its statement and gains the line naming its declarations, and the restated theorems leave `Suggested.lean`.

## N01 — The comparison-tree bullet of §1.5 could say where comparison trees are defined

The bullet (README line 188) describes comparison trees in words only. Naming ComparisonSortingAndSelection §1.1 in that sentence (in the prose, not on the `*Needs:*` line) would let a reader find the object the correspondence is about.

## Previous findings

- The review of `bb06fbe` had no finding (no R item). Its C01 (the module docstring did not mention the declarations of §1.5) — repaired: "The declarations at the end of the file are the exception: they state the targets that §1.5 names, interface statements for other roadmaps rather than headline theorems." Its C02, C03 and N01 stand as C01, C02 and N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Module docstring, added sentence: the declarations at the end state the targets §1.5 names | the ten declarations after the end of the namespace (from line 224), against §1.5 of the README | 1 inductive type, 5 definitions (`eval`, `cost`, `bind`, `step`, `subtreesBelow`), 4 theorems; each named in §1.5 (a)–(c); none is a headline of the Summary | true | none |
| The docstring's earlier sentences beside the new one | "every headline theorem … is stated here"; "remaining targets … not restated" | 17 theorems inside the namespace, unchanged; the only non-headline targets stated are the four of §1.5, which the new sentence excepts | consistent | none |
| 1.5(b) `length_subtreesBelow_lt` (cited by the changed text) | `n = 0`; a leaf, `n = 1`; `node v (leaf a) (leaf b)`, `n = 2`; `n = 1` on that node | `[]`: 0 < 1; `[leaf]`: 1 < 2; root and two leaves: 3 < 4; root only: 1 < 2 | holds | none |
| 1.5(a) `cost_bind` (cited by the changed text) | `T = leaf a`; `T = node v (leaf 0) (leaf 1)`, `k a = node w (leaf a) (leaf a)`, `x v = true` | leaf: `cost (k a) = 0 + cost (k a)`; node: 2 = 1 + 1 | holds | none |
| 1.5(c) `step_iterate_of_cost_le` (cited by the changed text) | a leaf, `t = 0`; one-node tree, `t = 1` and `t = 3`, `x v = false` | `leaf a = leaf a`; `step` gives `leaf 0`, fixed thereafter, and `eval = 0` | holds | none |

The rows for the untouched statements stand as in the previous review, of `bb06fbe`.

- Changed passage: two docstring lines of `Suggested.lean`; no declaration, README line, section, target or source added or changed. The changed text cites no other roadmap, so no table of supplier citations is owed; the three citations of §1.5 by ArithmeticTensorProductFormulaPartVII §§2.1–2.2 still resolve at this head.
- Pull request's text against the head: 134 inserted lines and none removed in this folder (README 63, `Suggested.lean` 71); one heading added (`### 1.5`); ten declarations added (1 + 5 + 4), as the description says; "two lines added inside the module docstring … no existing line of the file changes" holds; the other folder's `Suggested.lean` declares nothing, as stated; nothing changes outside the two folders. No sentence contradicts the head.
- Elaboration of `Suggested.lean`: 21 `sorry` warnings, nothing else; no `set_option`, no sorry'd data.
- Automatic checks: all passed. Dependency check: `depcheck: 122 roadmaps, 553 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b475b9e13469`. No fingerprint changes.
- Seeded sample: no sampled target falls in the changed lines; no locator was added or changed.
- Library: the 15 Tau Ceti declarations of C02 and the two folders of C01 were confirmed again on `main` and at the pin as the previous review recorded them.
- Filed text: none found.

Overlap check: read DecisionTreeComplexityPartII, BooleanFunctionAnalysis, BooleanCircuitsAndBitArithmetic, ThresholdFunctionsAndMargins and CommunicationComplexity; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only; 1 passage (the added docstring sentence) compared with 2 texts (BuhrmanDeWolf2002, Huang2019), none shared: it describes the file and has no counterpart in a source; largest share BuhrmanDeWolf2002, no locator added; contents not compared, no layer added, removed or reordered.

Research link: Layers 1–5 are the polynomial relations among decision-tree measures surveyed by Buhrman and de Wolf (2002), ending with Huang's proof (2019) of the sensitivity conjecture. §1.5 supplies decision trees with labelled leaves to ArithmeticTensorProductFormulaPartVII §§2.1–2.2. This rests on the README's sources and its consumer's README.

Scope: mainstream mathematics — headline targets in Huang, Annals of Mathematics 190 (2019), and Buhrman–de Wolf, Theoretical Computer Science 288 (2002), both venues checked in Crossref; the added §1.5 is the labelled-leaf decision tree of O'Donnell, Analysis of Boolean Functions, Cambridge University Press 2014, Def. 3.13, read in its arXiv edition.

## Not verifiable

- The locators of the untouched sections of the seeded sample were not rechecked in this incremental re-review.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
