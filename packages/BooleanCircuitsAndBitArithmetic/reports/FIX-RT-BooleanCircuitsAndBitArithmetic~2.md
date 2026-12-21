# FIX-RT-BooleanCircuitsAndBitArithmetic~2: red-team round 2 repaired

Both passes of round 2 accepted the roadmap with no finding. Between them they raise four small
corrections and six format notes, several of which coincide. All are applied; none is disputed.
No statement, bound or Lean declaration changed.

## RT-BooleanCircuitsAndBitArithmetic~2a/C01 (small) — applied

Route of 9.2: "has k + 2w_k + 4h + 2 gates" → "for h ≥ 1 and w_k ≥ 1, has …", plus two
sentences: k + 4h + 2 gates at w_k = 0; no gate at N = 1, h = 0. The 9.3 Check now opens
"For w_k ≥ 1 and k = 4w_k − 3 (5.3)".

## RT-BooleanCircuitsAndBitArithmetic~2a/C02, RT-BooleanCircuitsAndBitArithmetic~2b/N04 (small) — applied

The Dependencies paragraphs now list the other roadmaps that the needs lines cite: 2.2 with
DecisionTreeComplexity §1.1, 3.3 with PropositionalSatisfiability §1.1, 8.2 and 8.4 with
ComparisonSortingAndSelection §§4.1 and 4.2, and 8.5 with ComparisonSortingAndSelection §4.5. I
checked the other layers' paragraphs against their needs lines and found no further omission of
another roadmap.

## RT-BooleanCircuitsAndBitArithmetic~2a/N01 (format) — applied

8.4, partner bullet: "changes ρ if j < g and changes bit j − g of σ if j ≥ g" → "changes ρ and
keeps σ if j < g, and keeps ρ and changes bit j − g of σ alone if j ≥ g". Recomputed: the Check's
partners 4, 7, 1 of 5 = 2·2 + 1.

## RT-BooleanCircuitsAndBitArithmetic~2a/N02 (format) — applied

Needs line of 7.4: "§§4.2, 5.5 and 6.1" → "§§1.2, 1.3, 1.4, 4.2, 5.5 and 6.1" (low bits and the
repeated top bit, 1.2; products side by side, 1.4; feeding the comparison, 1.3). The
Dependencies sentence of 7.4 matches. Other sections reach 1.2–1.4 through the sections they cite.

## RT-BooleanCircuitsAndBitArithmetic~2a/N03, RT-BooleanCircuitsAndBitArithmetic~2b/N03 (format) — applied

`Suggested.lean`, line 36 of the module docstring (163 characters): broken after "(8.2);" into
three lines, the longest 90 characters. No line of the file now exceeds 100 characters.

## RT-BooleanCircuitsAndBitArithmetic~2b/C01 (small) — applied

8.2: "(Proved here.)" → "(Proved here; OAI26lib: HeckeWeil/Flats/Sort/Reorder.lean, act_cost, a form
of the statement for the networks of …/Sort/Pass.lean, … 2^h·1024·(1 + k + width) per layer, …
no bound on the depth.)"; act_cost is OAI26lib (Reorder) line 44. LoadTag.lean has only equal
values at equal keys, so 10.3 is unchanged.

## RT-BooleanCircuitsAndBitArithmetic~2b/C02 (small) — applied

8.4: "gives another merging network for two sorted sequences, which merges…" → "gives Batcher's
bitonic merging network in another form, a network that merges two sorted sequences by
merging…"; "builds a sorting network" → "builds the bitonic sorting network … (Theorem 6.8.3)".
Savage's Chapter 6 file, lines 1930 and 2020, names it so.

## RT-BooleanCircuitsAndBitArithmetic~2b/N01 (format) — applied

Downstream consumers, last entry: "(§8.1)" → "(ArithmeticTensorPricesPartII §8.1)" and "(§5.2)"
→ "(SatisfiabilityComplexity §5.2)", the forms the Scope section uses. Checked: derivability is
defined under ArithmeticTensorPricesPartII §8.1 at its open head, and SatisfiabilityComplexity
§5.2 on main is the Cook–Levin construction with clauses for each step.

## RT-BooleanCircuitsAndBitArithmetic~2b/N02 (format) — applied

Downstream consumers, opening sentence: "and what the target filed for it asks of this one" →
"and the use it plans to make of this one".

## Checks run

- `lake env lean packages/BooleanCircuitsAndBitArithmetic/Suggested.lean` (from the content
  checkout): elaborates. The only messages are the 17 warnings "declaration uses `sorry`", one
  per sorried theorem, as before. Only the module docstring changed. No declaration, binder or
  import changed, so the elaborated signatures in the worker's list still hold, and I did not
  repeat the `#check @name` comparison.
- Dependency check: `depcheck: 71 roadmaps, 258 edges, 0 problem(s)`. No UPWARD, CYCLE or moved
  line.
- Section check: `sections: 0 finding(s) against c3f1592440b9 (CYCLE, UNRESOLVED and HELD,
  NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- `sources.toml`: added `act_cost` to the OAI26lib locator's list for Sort/Reorder, and "8.2" to
  its `cited_for`. No new source and no new key.
- `additions.json`, the additions units and `design/plan.json`: unchanged.

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 2 Dependencies (2.2) | DecisionTreeComplexity §1.1 | yes, on main ("1.1 Decision trees") | yes | trees, evaluation, depth |
| Layer 3 Dependencies (3.3) | PropositionalSatisfiability §1.1 | yes, on main ("1.1 Clauses, models and entailment") | yes | clauses, CNF, models |
| Layer 8 Dependencies (8.2, 8.4) | ComparisonSortingAndSelection §§4.1 and 4.2 | yes, on main ("4.1 Networks, sorting and depth", "4.2 The zero–one principle") | yes | as cited on the needs lines of 8.2 and 8.4 |
| Layer 8 Dependencies (8.5) | ComparisonSortingAndSelection §4.5 | yes, on main ("4.5 Odd–even merge sort") | yes | as cited on the needs line of 8.5 |
| Downstream consumers (comparison) | ArithmeticTensorPricesPartII §8.1 | yes, at its open head | yes | the bullet *Derivability*: steps of at most max(4, w) bits at hand, constants free |
| Downstream consumers (comparison) | SatisfiabilityComplexity §5.2 | yes, on main ("5.2 Satisfiability is NP-complete") | yes | Cook–Levin: configurations at each time, clauses on a bounded number of cells for each step |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.2 route, count of the record test | h ≥ 1 and w_k ≥ 1; w_k = 0 and h ≥ 1; N = 1 (h = 0); N = 4, w_k = 1 | k + (2w_k − 1) + (4h − 3) + 2 + 4 = k + 2w_k + 4h + 2. At w_k = 0: k + (4h − 3) + 2 + 3 = k + 4h + 2 ≤ k + 2·0 + 4h + 2. At h = 0: only (0, 0) comparators, so 0 gates ≤ S·(…). At N = 4, w_k = 1 (h = 2): 1 + 2 + 8 + 2 = 13 = k + 12 at k = 1 | the bound of 9.2 holds in every case the layer admits | qualifiers and the two sentences added |
| 9.3 Check (difference of the two bounds) | w_k = 1, 2; w_k = 0 | per comparator, 9.2 minus 9.3 = (6w_k + 4h − 1 + 4L + 4w_d) − (4L + 4w_k + 4h + 4w_d + 1) = 2w_k − 2: 0 at w_k = 1, 2 at w_k = 2. At w_k = 0 the comparison of 5.3 does not apply, and k = 0 gives a difference of +1, not −2 | the formula needs w_k ≥ 1 | "For w_k ≥ 1 and k = 4w_k − 3 (5.3)" |
| 8.4 partner coordinates | h = 3, g = 1, i = 5; h = 3, g = 0, i = 5 | g = 1: stage 0 gives 4 (ρ 1 → 0, σ = 2 kept), stage 1 gives 7 (σ 2 → 3, ρ kept), stage 2 gives 1 (σ 2 → 0, ρ kept). g = 0: ρ = 0 always and σ = i, so every stage changes bit j of σ: 4, 7, 1 | holds | wording only |
| 8.4 Savage sentence | Savage Theorems 6.8.2 and 6.8.3 | C(k) = (k + 1)·2^k and D(k) = k + 1 on 2^(k+1) wires; at h = k + 1 these are h·2^(h−1) and h, as in 8.3 | holds | the network is named as Savage names it |
| 8.2 locator | act_cost and pass_cost against 8.2 | per layer of 2^(h−1) comparators, 2^h·1024·(1 + k + width) gates, i.e. 2048·(1 + k + width) per comparator, against k + 4w in 8.2; no depth bound | a form of the statement with a looser constant, as the Conventions define "where OAI26lib is cited beside it" | locator added |
| 7.4 needs | the rationals route at a = b = 1 (W = 3) | products of 3-bit × 1-bit words, keep 3 low bits (1.2), two side by side (1.4), then the signed comparison (1.3, 5.5): 2(3·1 + 0) + 9 = 15 gates, the Check's value | holds | needs completed |

## Filed text

| filed section | where | status |
|---|---|---|
| §7 | 7.4 | same; only the needs line and the Dependencies sentence changed |
| §8 | 8.2, 8.4 (the filed addition to ComparisonSortingAndSelection) | same statements. 8.2 gains a locator. 8.4's partner bullet now says what the filed sentence says ("keeps σ if j < g and keeps ρ, changing coordinate j − g of σ, if j ≥ g"). |
| §9 | 9.2, 9.3 | same statements. The route now carries the filed qualifiers of §9(c) ("w_k ≥ 1", "for h ≥ 1", "For N = 1 and h = 0 no comparator is used"), and adds the case w_k = 0 that the README's more general opening admits. |

## Beyond the filed text

- 9.2: the sentence on w_k = 0 (the README's Layer 9 does not require w_k ≥ 1, unlike the filed
  §9(c)).
- 8.2: the OAI26lib locator for act_cost.

## Doubts about the filed text

- none

## For the maintainer

- No Lean name changed, and no section id changed. Only the module docstring of `Suggested.lean`
  changed.
- The questions for the human reviewers in both passes (scope of 10.3, NEXPNotSubsetPPoly's own
  circuits, the filed §4.6 addition to ComparisonSortingAndSelection, the licence class of
  OAI26lib) list no finding, and nothing was changed for them.
