# Review of DecisionTreeComplexity (pull request #8104 at bb06fbe)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 132 changed lines since `b475b9e`. The change adds §1.5, decision trees with values in any set, with ten declarations at the end of `Suggested.lean`; I recomputed its statements and Checks, proved its four theorems on a copy of the file, compared it with the trees the pinned Tau Ceti has, and confirmed that it states what ArithmeticTensorProductFormulaPartVII §§2.1–2.2 take from it. Accepted with no finding: three small corrections (the module docstring the addition outdates, and two on untouched text for a separate pull request) and one format note, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — The module docstring of `Suggested.lean` no longer describes the file

Lines 6–10 say the file states the headline theorems "together with the few definitions they need" and that "the README's remaining targets, API lists and Checks are not restated". The block the change appends (from line 222) states the targets of §1.5, which are interface statements other roadmaps use and not headline theorems, so a reader of the docstring does not expect them. A supplier addition leaves old lines as they are, so this belongs to the next revision of the file: one sentence such as "It also states the signatures of §1.5, which other roadmaps use" would make the docstring true.

## C02 — Untouched text: Scope and ownership (README lines 608 and 610) calls two roadmaps on main "open"

PolynomialInterpolationAndBestApproximation and BooleanFunctionAnalysis are each described as "(an open roadmap, not on main)". Both folders are on `main`. Dropping the two parentheses makes the lines true. For a separate pull request; the change does not affect these lines.

## C03 — Untouched text: the items of 1.1–1.4, 2.1 and 2.2 do not name the Tau Ceti declarations that realise them

The pinned Tau Ceti declares `TauCeti.DecisionTree` with `eval` and `depth` and `TauCeti.decisionTreeDepth` (TauCeti/Combinatorics/DecisionTree/Basic.lean); `TauCeti.IsCertificate`, `TauCeti.certComplexity`, `TauCeti.sensitivity`, `TauCeti.blockSensitivity` and the three theorems of the chain, `TauCeti.sensitivity_le_blockSensitivity`, `TauCeti.blockSensitivity_le_certComplexity`, `TauCeti.certComplexity_le_decisionTreeDepth` (DecisionTree/Sensitivity.lean); `TauCeti.existsUnique_exactlyRepresents` and `TauCeti.totalDegree_eq_exactDegree` (BooleanFunction/Degree.lean); and `TauCeti.exactDegree_le_decisionTreeDepth` (DecisionTree/Degree.lean). No item of the README carries an `*In Tau Ceti:*` line, and `Suggested.lean` still states these results with `sorry`. For a separate pull request: each item keeps its statement and gains the line naming its declarations, and the restated theorems leave `Suggested.lean`.

## N01 — The comparison-tree bullet of §1.5 could say where comparison trees are defined

The bullet (README line 188) describes comparison trees in words only. Naming ComparisonSortingAndSelection §1.1 in that sentence (in the prose, not on the `*Needs:*` line) would let a reader find the object the correspondence is about.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.5 `ValuedDecisionTree`, `eval`, `cost` | `V` empty; `node v (leaf 0) (leaf 1)` | empty `V`: leaves only, cost 0; `x v = true`: value 1, cost 1; `x v = false`: value 0, cost 1 | holds | none |
| 1.5(a) `eval_bind`, `cost_bind` | `T` a leaf; `T = node v (leaf 0) (leaf 1)`, `k a = node w (leaf a) (leaf (a+10))`, `x v = x w = true` | leaf: `k a` both sides, cost `0 + cost (k a)`; value 11 = 11, cost 2 = 1 + 1; proved by induction on `T` | holds | none |
| 1.5(a) finite families | `I = ∅`; `I` of two one-node trees | leaf of the empty tuple, cost 0 = empty sum; grafted tree: value the pair, cost 2 = 1 + 1 | holds | none |
| 1.5(b) `length_subtreesBelow_lt` | `n = 0`; leaf, `n = 1`; two levels, `n = 2`; complete tree | 0 < 1; 1 < 2; 3 < 4 (by `rfl`); `2^n − 1 < 2^n`, so the bound is tight; proved `length + 1 ≤ 2^n` | holds | none |
| 1.5(c) `step_iterate_of_cost_le`, `min` form | leaf with `t = 0`; `node v (node w (leaf a) (leaf b)) (leaf c)`, `x v = false`, `x w = true` | leaf: itself; iterates `T`, `node w …`, `leaf b`, `leaf b`: depth `min(t, 2)`; `t = 1 < 2` is a node, excluded by the hypothesis; proved | holds | none |
| 1.5(c) run through `Q`, `σ` | `Q` = subtrees on the path of `x`; `Q = {T}`, `T` a node; `σ` arbitrary off the path | on-path: each iterate lies in `Q`, so `σ` is forced to the subtree at the answer, equal to `step x`; `{T}`: hypothesis fails at step 1 | holds | none |
| 1.5 depth against largest cost | the tree of the first Check over `Fin 2`; `n = 0` | depth 3; cost ≤ 2 at all four inputs (`decide`), cost 2 at `x v = false`; `Fin 0`: leaves only, 0 = 0 | holds | none |
| 1.5 comparison-tree correspondence | `TauCeti.CompTree.node i j l r` at the pin; `n = 2`, bits `(0,1) = (1,0) = true` | pin: `l` when `x i < x j`, so `t₁ = l`, `t₀ = r`; cost `+1` per node on both sides; both bits true needs `x 0 < x 1 < x 0` | holds | N01 |
| 1.5 Checks | the three bullets | depth 3 against cost 2; 3 < 4, 1 < 2, 0 at depth below 0; leaf-counting cost gives `c'(k a)` against `1 + c'(k a)` | all true; the third separates the two costs | none |
| 1.1 as the case `V = Fin n`, `α = Bool` | BuhrmanDeWolf2002 §3.1 (lines 151–162); `TauCeti.DecisionTree.eval` at the pin | leaves labelled 0 or 1, 0 to the left subtree; the same recursion `if x i then t₁ else t₀` | agrees | none |
| Scope lines 608, 610 (C02) | the two folders on `main` | both present | out of date | C02 |
| Tau Ceti record (C03) | 15 declarations grepped at the pin | all present in the four files named | realised, not named | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ArithmeticTensorProductFormulaPartVII §2.1 | DecisionTreeComplexity §1.5 (a) | yes | yes | values compose, costs add; families by the corollary of (a) |
| ArithmeticTensorProductFormulaPartVII §2.2 (i) | DecisionTreeComplexity §1.5 (b) | yes | yes | the same strict bound `< 2^n` |
| ArithmeticTensorProductFormulaPartVII §2.2 (ii) | DecisionTreeComplexity §1.5 (c) | yes | yes | the `min(t, cost)` form and the clause on `Q`, `σ` |

§1.5 itself cites no other roadmap; its `*Needs:*` is 1.1 of this roadmap.

- Previous review (same head): no finding. Its C01 (the description did not name the section and declarations added) is repaired: the description now reads "Supplier addition: DecisionTreeComplexity §1.5, decision trees with values in any set … the inductive type `ValuedDecisionTree`, five definitions, and four theorems stated with `sorry`", which the head bears out (1 + 5 + 4 = 10 declarations, one heading). Its C02, C03, C04 and N01 are not repaired and lie in text a supplier addition leaves alone: C01, C02, C03 and N01 above.
- Sources: §1.5 carries no locator and is derived from its own definitions (route by induction, visible in the section); of the seeded sample only 1.5 falls in the change. BuhrmanDeWolf2002 §3.1 was read for the comparison with 1.1.
- Library declarations opened at the pin: `TauCeti.DecisionTree`, `eval`, `depth` (TauCeti/Combinatorics/DecisionTree/Basic.lean), `TauCeti.CompTree`, `eval`, `cost`, `depth` (TauCeti/Combinatorics/ComparisonTree/Basic.lean); 15 names grepped for C03. Neither library has a decision tree over an arbitrary type of Boolean variables with values in any type: Mathlib has no decision-tree file, and Tau Ceti's inductive trees are those two, so §1.5 restates nothing.
- Cross-roadmap: the three citations of §1.5 by its consumer resolve (table); a search of the open heads and main for trees with general values finds only §1.5 and its consumer.
- Supplier addition: one section at the end of Layer 1, after 1.4 and before `### Examples`, id 1.5 the next free one; no old line changed, no list line added, no record line, no gap; the declarations stand after the end of the namespace under their full names with every binder explicit.
- Automatic checks: all passed. Dependency check: `depcheck: 113 roadmaps, 510 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b475b9e13469`. Signs: `signs: 0 problem(s)`. Nothing changes outside the two folders of the pull request; no fingerprint changes.
- Elaboration of `Suggested.lean`: 21 `sorry` warnings (17 old, 4 new), nothing else; no `set_option`, no sorry'd data. One-tactic probe on a copy: `simp` with the definitions closes none of the three theorems tried; all four were proved there by structural induction (`eval_bind`, `cost_bind`, `length + 1 ≤ 2^n`, `step_iterate_of_cost_le`).
- Filed text: none found.

Downstream use: ArithmeticTensorProductFormulaPartVII §2.1, 4 clauses: query tree → §1.5 `ValuedDecisionTree`; value and time → §1.5 `eval`, `cost`; composition → §1.5(a) `eval_bind`, `cost_bind`; finite families → §1.5(a) corollary.
Downstream use: ArithmeticTensorProductFormulaPartVII §2.2, 4 clauses: subtrees at depth below n → §1.5(b); position after t steps → §1.5(c) `min` form; run through a coded pool → §1.5(c) clause on `Q`, `σ`; processor → ArithmeticTensorProductFormulaPartIV §9.1 (the consumer's own supplier).

Overlap check: read DecisionTreeComplexityPartII, BooleanFunctionAnalysis, BooleanCircuitsAndBitArithmetic, ThresholdFunctionsAndMargins, CommunicationComplexity and ComparisonSortingAndSelection; nothing shared (BooleanCircuitsAndBitArithmetic §2.2 cites §1.1 and states no tree with general values). Comparison trees stay with ComparisonSortingAndSelection §1.1; §1.5 states only the correspondence.

Source independence: changed passages only; 6 passages of §1.5 and its docstrings compared with 2 texts (BuhrmanDeWolf2002 §3.1 and the docstrings of the pinned Tau Ceti trees), none shared beyond the standard phrase "the label of the leaf reached by"; largest share BuhrmanDeWolf2002, and §1.5 adds no locator; contents not compared, no layer added, removed or reordered.

Research link: Layers 1–5 are the polynomial relations among decision-tree measures surveyed by Buhrman and de Wolf (2002), ending with Huang's proof (2019) of the sensitivity conjecture. §1.5 supplies decision trees with labelled leaves to ArithmeticTensorProductFormulaPartVII §§2.1–2.2. This rests on the README's sources and its consumer's README.

Scope: mainstream mathematics — headline targets in Huang, Annals of Mathematics 190 (2019), and Buhrman–de Wolf, Theoretical Computer Science 288 (2002), both venues checked in Crossref; the added §1.5 is the labelled-leaf decision tree of O'Donnell, Analysis of Boolean Functions, Cambridge University Press 2014, Def. 3.13, read in its arXiv edition.

## Not verifiable

- A refereed statement of grafting, of the count of positions and of the run through a pool, in the form of §1.5, was not looked up: the section cites none and its route was proved in Lean instead.
- The locators of the untouched sections of the seeded sample were not rechecked in this review of the change.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
