# Review of DecisionTreeComplexity (pull request #8104 at bb06fbe)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 132 changed lines since `b475b9e`. The change adds §1.5, decision trees with values in any set, with ten declarations; I checked it against Buhrman–de Wolf §3.1 and O'Donnell Def. 3.13, proved its four theorems in Lean, recomputed its Checks, and confirmed that it states exactly what ArithmeticTensorProductFormulaPartVII §§2.1–2.2 take from it. Accepted with no finding: four small corrections (the description, the module docstring the addition outdates, and two on untouched text for a separate pull request) and one format note, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — The description does not say which section and which declarations DecisionTreeComplexity gains

The description says only "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". The head adds one section, §1.5 at the end of Layer 1, and ten declarations at the end of that roadmap's `Suggested.lean`. Whoever approves the DecisionTreeComplexity part needs to know both. A sentence that would be right: "Supplier addition to `TauCetiRoadmap/DecisionTreeComplexity`: §1.5, *Decision trees with values in any set*, at the end of its Layer 1, and its ten declarations (`ValuedDecisionTree` with its value, cost, grafting, one-step run and subtrees at bounded depth, and four theorems) at the end of its `Suggested.lean`; no existing line of that folder changes."

## C02 — The module docstring of `Suggested.lean` no longer describes the file

Lines 6–10 say the file states the headline theorems "together with the few definitions they need" and that "the README's remaining targets, API lists and Checks are not restated". The new block (lines 222–289) states the targets of §1.5. These are interface results that other roadmaps use, not headline theorems. The rule for supplier additions keeps old lines unchanged, so this belongs with the next revision of the file (with C03 and C04). One sentence would fix it, for example: "It also states the signatures of §1.5, which other roadmaps use."

## C03 — Untouched text: Scope and ownership (lines 608 and 610) calls two roadmaps on main "open"

PolynomialInterpolationAndBestApproximation and BooleanFunctionAnalysis are both described as "(an open roadmap, not on main)". Both folders are on `main` at the merge base `b475b9e`. In particular, 4.3 of the first states `abs_derivative_le_sq_mul` as the supplier contract says. Dropping the two parentheses would make the lines true. This is for a separate pull request.

## C04 — Untouched text: the items of 1.1–1.4, 2.1 and 2.2 name none of the Tau Ceti declarations that now realise them

The pinned Tau Ceti has these declarations:
- 1.1: `TauCeti.DecisionTree`, `TauCeti.DecisionTree.eval`, `TauCeti.DecisionTree.depth` and `TauCeti.decisionTreeDepth`, the last with the same `sInf` body.
- 1.2 and 1.3: `TauCeti.IsCertificate`, `TauCeti.certComplexityAt`, `TauCeti.certComplexity`, `TauCeti.certComplexityOn`, `TauCeti.flipBlock`, `TauCeti.sensitivity` and `TauCeti.blockSensitivity`.
- 1.4: `TauCeti.sensitivity_le_blockSensitivity`, `TauCeti.blockSensitivity_le_certComplexity` and `TauCeti.certComplexity_le_decisionTreeDepth`.
- 2.1: `TauCeti.existsUnique_exactlyRepresents` and `TauCeti.totalDegree_eq_exactDegree`.
- 2.2: `TauCeti.exactDegree_le_decisionTreeDepth`.

None of the items has an `*In Tau Ceti:*` line. `Suggested.lean` still states six of these results with `sorry` (lines 100–146).

For a separate pull request, each of these items would gain an `*In Tau Ceti:*` line, and the restated theorems would leave `Suggested.lean`.

## N01 — The comparison-tree bullet of §1.5 (line 188) could name where comparison trees are defined

The comparison-tree bullet of §1.5 (line 188) describes comparison trees in words. Naming ComparisonSortingAndSelection §1.1 in that prose sentence (not on the `*Needs:*` line) would let a reader find the object the correspondence is about.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.5 `ValuedDecisionTree`, `eval`, `cost` | `V` empty; `T = node v (leaf 0) (leaf 1)` | empty `V`: only leaves, cost 0; `x v = true`: value 1, cost 1; `x v = false`: value 0, cost 1 | holds | none |
| 1.5(a) `eval_bind`, `cost_bind` | `T` as above, `k a = node w (leaf a) (leaf (a+10))`, `x v = x w = true`; `T` a leaf | value 11 = 11; cost 2 = 1 + 1; leaf: `0 + cost (k a)`; proved by induction in Lean | holds | none |
| 1.5(a) finite families | `I = ∅`; two one-node trees on `v`, `w` | leaf of the empty tuple, cost 0 = empty sum; grafted pair tree cost 2 = 1 + 1, value the pair | holds | none |
| 1.5(b) `length_subtreesBelow_lt` | `n = 0`; leaf with `n = 1, 5`; two levels of nodes with `n = 2`; complete tree | 0 < 1; 1 < 2, 1 < 32; 3 < 4; `2^n − 1 < 2^n`, tight; proved `length + 1 ≤ 2^n` | holds | none |
| 1.5(c) `step_iterate_of_cost_le` and `min` form | `T = node v (node w (leaf a) (leaf b)) (leaf c)`, `x v = false`, `x w = true`; leaf, `t = 0` | iterates `T`, `node w …`, `leaf b`, `leaf b`; cost 2, so `min(t, 2)` matches; `t = 1 < 2` gives a node (excluded); proved | holds | none |
| 1.5(c) run through `Q`, `σ` | `Q = {T}` for a node; `Q` = the path's subtrees; path leaving `Q` | `{T}`: path leaves `Q` at step 1, so the hypothesis fails; path in `Q`: iterates equal `step x`; `x v = true` reaches `leaf c ∉ Q`, so excluded | holds | none |
| 1.5 depth versus largest cost | the Check's tree; `node v (node w L L) L`; `V = Fin 0` | depth 3, largest cost 2; depth 2 = cost 2 at `x v = false`; leaves only, 0 = 0; proved `cost ≤ depth` | holds | none |
| 1.5 comparison-tree correspondence | `n = 2`, `node 0 1 (leaf 0) (leaf 1)` mapped to `node (0,1) (leaf 1) (leaf 0)`; inputs `(5,7)`, `(5,5)` | both give 0, then both give 1 (a tie goes to the second subtree); bits `(0,1) = (1,0) = true` need `x0 < x1 < x0`, which no input satisfies | holds | N01 |
| 1.5 Checks | the three bullets | depth 3, cost 2; `3 < 4`, `1 < 2`, `0 < 1`; leaf-counting cost gives `c'(k a)` against `1 + c'(k a)` | all true; the third separates the two costs | none |
| 1.1 as `V = Fin n`, `α = Bool` | BuhrmanDeWolf2002 §3.1, p. 5 (lines 151–159); the two `eval` bodies | leaves labelled 0/1, internal nodes labelled by variables; identical recursion `if x i then t₁ else t₀` | agrees | none |
| Headline chain and bounds (untouched) | all Boolean functions with `n ≤ 3` | 0 violations of `s ≤ bs ≤ C ≤ D`, `deg ≤ D`, `C ≤ s·bs`, `bs ≤ 2deg²`, `D ≤ deg²·bs`, `deg ≤ s²`, `bs ≤ 2s⁴`; `n = 3`: 8 with `deg < D`, as 2.2 says | holds | none |
| Scope lines 608, 610 (C03) | the tree at the merge base | both folders present at `b475b9e` | out of date | C03 |
| Tau Ceti record (C04) | `TauCeti.decisionTreeDepth`, `TauCeti.IsCertificate` and the chain theorems at the pin | same `sInf` body and certificate condition as `Suggested.lean`; chain proved | realised, not named | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ArithmeticTensorProductFormulaPartVII §2.1 | DecisionTreeComplexity §1.5(a) | yes, README line 167 | yes | values compose and costs add; families come from the corollary |
| ArithmeticTensorProductFormulaPartVII §2.2(i) | DecisionTreeComplexity §1.5(b) | yes, line 172 | yes | the same strict bound `< 2^n` |
| ArithmeticTensorProductFormulaPartVII §2.2(ii) | DecisionTreeComplexity §1.5(c) | yes, line 175 | yes | `min(t, cost)` form and the clause on `Q` at lines 176–183 |

§1.5 itself cites no other roadmap.

- Previous review (of the roadmap's own pull request): no findings; its C01 (version of Huang's Theorem 1.5) and N01 concern untouched text and stand as they were.
- Sources: §1.5 carries no locator; its objects were read against BuhrmanDeWolf2002 §3.1, p. 5 and O'Donnell, *Analysis of Boolean Functions*, Defs. 3.13–3.14 (arXiv edition, lines 2814–2837); venues of Huang2019 and BuhrmanDeWolf2002 were confirmed in Crossref.
- Library declarations opened at the pin: 20 in Tau Ceti (`TauCeti/Combinatorics/DecisionTree/{Basic,Sensitivity,Degree}.lean`, `TauCeti/Combinatorics/BooleanFunction/Degree.lean`, `TauCeti/Combinatorics/ComparisonTree/Basic.lean`); Mathlib has no decision-tree type and no free monad (`Mathlib/Control/Monad` holds `Basic`, `Cont`, `Writer`), so §1.5 duplicates nothing.
- Cross-roadmap: the 3 citations of §1.5 by its consumer resolve (table). DecisionTreeComplexityPartII, BooleanCircuitsAndBitArithmetic, ComparisonSortingAndSelection, CommunicationComplexity and ThresholdFunctionsAndMargins state no tree with general values, no grafting and no run.
- Automatic checks: all passed at this head. The dependency check printed `depcheck: 85 roadmaps, 336 edges, 0 problem(s)` and the section check printed `sections: 0 finding(s) against b475b9e13469`. The only changes outside the folder are the pull request's own ArithmeticTensorProductFormulaPartVII. No unit's fingerprint changes.
- Elaboration of `Suggested.lean`: 21 `sorry` warnings (17 old, 4 new) and no other message. There is no `set_option` and no sorry'd data. The ten new declarations stand outside the namespace with all binders explicit, so none can drop a hypothesis, and their elaborated types match §1.5.
- One-tactic probe on a copy of the file: none of the four new theorems closes with `simp`, `rfl`, `omega`, `simp_all [bind, eval]` or `decide`. All four, and `cost ≤ depth`, were proved there by structural induction.
- Filed text: none found.

Downstream use: ArithmeticTensorProductFormulaPartVII §2.1(i), 4 clauses: query tree → §1.5 `ValuedDecisionTree` over the inbox variables; value and time → §1.5 `eval`, `cost`; composition of values and times → §1.5(a) `eval_bind`, `cost_bind`; finite families → §1.5(a) corollary.
Downstream use: ArithmeticTensorProductFormulaPartVII §2.2, 4 clauses: subtrees at depth below n → §1.5(b) `length_subtreesBelow_lt`; position after t steps → §1.5(c) `min(t, cost)` form; run through a pool by a partial successor map → §1.5(c) clause on `Q`, `σ`; processor carrier → ArithmeticTensorProductFormulaPartIV §9.1 (the consumer's supplier, outside this folder).

Overlap check: read DecisionTreeComplexityPartII, BooleanCircuitsAndBitArithmetic, ThresholdFunctionsAndMargins, CommunicationComplexity, BooleanFunctionAnalysis and ComparisonSortingAndSelection. Comparison trees are owned by ComparisonSortingAndSelection §1.1, and §1.5 only states a correspondence with them. Otherwise nothing is shared, and §1.5 is the only owner of trees with general values over Boolean variables.

Source independence: changed passages only. I compared 7 passages with 4 texts: BuhrmanDeWolf2002 §3.1, ODonnell2014 Defs. 3.13–3.14, the OpenAI library's `Tree.lean` (other carrier, binder names and argument order) and ComparisonSortingAndSelection §1.1 with Tau Ceti `CompTree`. The longest shared run is 6 words, "the label of the leaf reached by", a standard phrase. Largest share: BuhrmanDeWolf2002, 16 of 25 locators; §1.5 adds none. Contents not compared, since no layer was added, removed or reordered.

Research link: Layers 1–5 are the polynomial relations among decision-tree measures surveyed by Buhrman and de Wolf (2002), ending with Huang's proof (2019) of the sensitivity conjecture. §1.5 supplies decision trees with labelled leaves (O'Donnell 2014, Def. 3.13) to ArithmeticTensorProductFormulaPartVII §§2.1–2.2. This rests on the README's sources and texts I read.

Scope: mainstream mathematics — headline targets in Huang, Annals of Mathematics 190 (2019), and Buhrman–de Wolf, Theoretical Computer Science 288 (2002), both venues checked in Crossref; the added §1.5 is the labelled-leaf decision tree of O'Donnell, Analysis of Boolean Functions, Cambridge University Press 2014, Def. 3.13, read in its arXiv edition.

## Not verifiable

- Refereed statements of the composition of decision trees (as in the composition theorems of Tal and of Montanaro) were not opened. §1.5(a) rests on its own route, which I proved in Lean.
- The journal texts of Huang and of Buhrman–de Wolf were not read. Their venues come from Crossref, and the locators of the untouched text were not rechecked.
- The OpenAI library's `Tree.lean` (commit 25d68c0) was read through an extract of its definitions and signatures, not line by line.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
