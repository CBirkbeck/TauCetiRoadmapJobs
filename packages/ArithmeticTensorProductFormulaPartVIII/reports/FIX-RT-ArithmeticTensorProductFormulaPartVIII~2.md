# FIX-RT-ArithmeticTensorProductFormulaPartVIII~2

Repair of red-team round 2 (reviews `RT-ArithmeticTensorProductFormulaPartVIII~2a` and `~2b`, both of head c88a7b5). The two findings are the same finding, and it is settled once. There are also one small correction and three format notes. Only `README.md` changed.

## RT-ArithmeticTensorProductFormulaPartVIII~2a/F01, RT-ArithmeticTensorProductFormulaPartVIII~2b/F01 (P2) — applied

Right. The filed text cites Part IV §4 for stable sorting, which is ArithmeticTensorProductFormulaPartIV §4.2(ii). The routes, *Needs:* lines and Dependencies of 7.4, 12.1 and 13.1 now cite that section instead of BooleanCircuitsAndBitArithmetic §§9.1–9.2. 7.4's unique accepted table now cites Mathlib `Tuple.eq_sort_iff'`. The Summary, Conventions, Scope and contracts follow.

## RT-ArithmeticTensorProductFormulaPartVIII~2a/N01 (format note) — applied

Conventions, "Clause labels": "Each label occurs once in its layer" → "In each of Layers 1–14 each label occurs once". A scan of the list and "Prove (x)" labels found repeats only in Layer 0, where (i)–(vii) recur across 0.1, 0.2, 0.3 and 0.5.

## RT-ArithmeticTensorProductFormulaPartVIII~2a/N02 (format note) — applied

Conventions, "Points and views": "A *tip* of dimension k …" → "Tips, poles and Tip_k are those of ArithmeticTensorProductFormulaPartIV, Conventions: a *tip* of dimension k …". At head a9f7484, Part IV's Conventions, "Points", defines tips, poles and Tip_k in the same way.

## RT-ArithmeticTensorProductFormulaPartVIII~2b/C01 (small correction) — applied

Downstream consumers: "the parts planned to prove the stamp class and the orientation class" → "ArithmeticTensorProductFormulaPartIV §10.4, which proves the stamp class, and the part planned to prove the orientation class". §10.4, "The stamp class holds", exists at Part IV's head a9f7484, which agrees with 0.9 and Scope.

## RT-ArithmeticTensorProductFormulaPartVIII~2b/N01 (format note) — applied

The Check "Negative costs" of 0.5 now lists (pull) too. It adds "so that the conclusion's function is 0 as well (for (pull), 0∘s = 0); (zero) concludes with 0". The induction is recomputed for all eight rules in the table below.

## The repair of F01 in detail

Evidence, read at the pins and heads:
- **ArithmeticTensorProductFormulaPartIV §4.2(ii)** at head a9f7484:
  - keys κ in a linearly ordered encoded α whose comparison has Gates with k, and data in an encoded β, both of finite width;
  - σ = `Tuple.sort` κ;
  - (κ, δ) ↦ δ∘σ has Gates with C_sort(n, k + width α + width β), and κ ↦ σ and κ ↦ σ⁻¹ have explicit bounds.
  - Its `## Downstream consumers` already names this roadmap as a user of 4.2(ii).
- **What 7.4 uses.** OAI26lib Speed/Radix/Local.lean (`Local.check`, `Local.verify`, `Local.check_gates`) shows:
  - the order check is `StrictMono` of (address, gathering index);
  - `verify` proves uniqueness by Mathlib `Tuple.eq_sort_iff'`;
  - no sorting circuit is used.
  
  BooleanCircuitsAndBitArithmetic §9.1 states only what a Bool-sorting network outputs, which is not uniqueness of the accepted table. So 7.4 cites ArithmeticTensorProductFormulaPartIV §4.2(ii) for the stable sorting permutation, as filed ("Part IV §4 (the stable sorting permutation)"), and Mathlib `Tuple.eq_sort_iff'` (Mathlib/Data/Fin/Tuple/Sort.lean:169) for uniqueness. BooleanCircuitsAndBitArithmetic §9.2 was never used by 7.4.
- **What 12.1 and 13.1 use.** Step 6 of 12.1 (grids sorted by room) and 13.1(b) (validity decided by sorting dst by itself and src by dst, inside a map with a gate budget) use the sorted map with its gate count, which is 4.2(ii).

Old → new, every occurrence:
- 7.4 route: "(the stable sort, BooleanCircuitsAndBitArithmetic §9.1)" → "it is the stable sort of ArithmeticTensorProductFormulaPartIV §4.2(ii), by Mathlib `Tuple.eq_sort_iff'`".
- 7.4 *Needs:*: "BooleanCircuitsAndBitArithmetic §§9.1 and 9.2; Mathlib `Tuple.sort`" → "ArithmeticTensorProductFormulaPartIV §4.2; Mathlib `Tuple.sort`, `Tuple.eq_sort_iff'`".
- Layer 7 Dependencies: "… 7.3 and BooleanCircuitsAndBitArithmetic §§9.1 and 9.2" → "… 7.3, ArithmeticTensorProductFormulaPartIV §4.2 and Mathlib".
- 12.1, step 6, *Needs:* and Layer 12 Dependencies: BooleanCircuitsAndBitArithmetic §9.2 → ArithmeticTensorProductFormulaPartIV §4.2 (and §4.2(ii) in the route).
- 13.1(b) route, *Needs:* and Layer 13 Dependencies: the same change. The route now reads "the stable sort and its gate counts, ArithmeticTensorProductFormulaPartIV §4.2(ii), with Mathlib `Tuple.sort`".

The same pattern elsewhere in the README:
- **Summary, second paragraph.**
  - Part IV now also supplies "stable sorting by keys with its gate counts".
  - BooleanCircuitsAndBitArithmetic supplies "circuits"; the words "and stable sorting" are gone.
- **Conventions, "The other parts".** Adds ", and 7.4, 12.1 and 13.1 cite its stable sorting (its 4.2(ii))".
- **Scope, "Left to other roadmaps".**
  - The BooleanCircuitsAndBitArithmetic bullet drops "stable sorting and its circuits" and §§9.1, 9.2.
  - A new bullet reads "Stable sorting by keys on encoded sets, with its gate counts: ArithmeticTensorProductFormulaPartIV §4.2(ii), which rests on the sorting circuits of BooleanCircuitsAndBitArithmetic §§9.2 and 9.3". Part IV's 4.2 route and *Needs:* cite those sections.
  - The bullet of what is not used now reads "the family's bound for batched lookup … §§3.3, 4.2(iv) and 7.4". Stable sorting is no longer listed there.
- **Supplier contracts.**
  - *From Mathlib*: "`Tuple.sort`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort` (7.4, 13.1, through BooleanCircuitsAndBitArithmetic §9.1)" → `Tuple.sort` (7.4, 13.1) and `Tuple.eq_sort_iff'` (7.4), each with what is used.
  - *From …PartIV*: a new last bullet for §4.2(ii) states the hypotheses, C_sort(n, w) = 2^64·(1 + n)·(1 + ⌈log₂ n⌉)²·(1 + ⌈log₂ n⌉ + w) as Part IV defines it, and the three uses. The subsection's opening sentence now says that 0.1–0.6, 0.8 and 0.9 recall all but this last item.
  - *From …BooleanCircuitsAndBitArithmetic*: the §§9.1–9.2 line is removed, because no section uses those sections now.

Left as it is: the Scope sentence "the stable sorting permutation (Mathlib `Tuple.sort`)", and the Checks of 7.4 and 13.1 (recomputed below).

## Adversarial pass on the changed text

| statement | instances | values | result | change |
| --- | --- | --- | --- | --- |
| 7.4: the accepted table is the stable sort (`Tuple.eq_sort_iff'`) | row keys (1, 0, 1); σ = (1, 0, 2) and σ′ = (1, 2, 0); n = 0 | σ: pairs (0, 1), (1, 0), (1, 2), strictly increasing, accepted. σ′: (0, 1), (1, 2), (1, 0), not increasing, rejected, although its keys (0, 1, 1) are nondecreasing. n = 0: the only permutation is accepted | holds; the unstable variant is excluded | F01 |
| 13.1(b) through 4.2(ii) at κ = dst | dst = (1, 2, 0), src = (0, 0, 1); dst = (0, 0, 2) | σ = `Tuple.sort` dst = (2, 0, 1) = dst⁻¹; dst∘σ = (0, 1, 2); src∘σ = (1, 0, 0) = tgt of the Check of 0.4. Non-bijective: σ = id, dst∘σ = (0, 0, 2) ≠ id | holds; Check unchanged | F01 |
| 12.1 step 6 through 4.2(ii) | rooms (5, 1, 2, 1) | stable σ = (1, 3, 2, 0) gives (1, 1, 2, 5), and the tie 1, 1 keeps positions 1 before 3. Dealing into 2 columns gives sums 3 and 6, and 2·6 = 12 ≤ 9 + 10 = 19 | Check holds | F01 |
| C_sort in the contract line | n = 0; n = 1, w = 0 | 2^64·1·1·(1 + w); 2^64·2·1·1 = 2^65 (⌈log₂ 1⌉ = 0) | positive and defined at every n, as in Part IV | F01 |
| contract, `Tuple.eq_sort_iff'` | statement at the pin, line 169 | σ = sort f ↔ StrictMono (σ.trans (graphEquiv₁ f)); graphEquiv₁ f i = (f i, i) in α ×ₗ Fin n; needs `LinearOrder α` | matches the contract line, which states the linear order | F01 |
| 0.5 Check "Negative costs" | each rule with a negative total | (mono) b < 0 and a ≤ b give a < 0; (mul) a + b < 0 gives a < 0 or b < 0, so f·g = 0; (pull) cost a with f = 0 gives f∘s = 0; (wires) a + Σ‖p_i − q_i‖·⌈log₂\|Y_i\|⌉ < 0 gives a < 0, so the sum is 0; (mix) a + 8kr⌈log₂\|I\|⌉ < 0 with r ≥ 0 gives a < 0; (place) r·a < 0 with r > 0 gives a < 0; (zero) has function 0; (here) costs 0 | holds | ~2b/N01 |
| "In each of Layers 1–14 each label occurs once" | scan of "- (x)" and "Prove (x)" labels per layer | Layers 1–14: no repeats. Layer 0: (i), (ii) three times each (0.1, 0.2, 0.3) and (iii)–(vii) twice each | holds as restricted | ~2a/N01 |
| tips from Part IV's Conventions | k = 0, k = 2 | Part IV "Points": tips (σ, i), pole σ·e_i, Tip_k the 2k tips. Tip_0 = ∅ in both; \|Tip_2\| = 4 | identical | ~2a/N02 |
| consumers bullet | Part IV head a9f7484 | heading "10.4 The stamp class holds", statement "The stamp class holds" | holds | ~2b/C01 |

## Checks

- **Suggested.lean.** `lake env lean packages/ArithmeticTensorProductFormulaPartVIII/Suggested.lean`, run from the content checkout, exits 0 with no output. The file is unchanged and declares nothing, so there is nothing for a `#check` comparison.
- **Dependency check.** Output:
  ```
  depcheck: 86 roadmaps, 347 edges, 0 problem(s)
  ```
  There is no UPWARD and no CYCLE line. No `moved:` line appears either, because the merge-order file given for this round already places this roadmap at 552, right after ArithmeticTensorProductFormulaPartIV at 551. The edge count is unchanged: ArithmeticTensorProductFormulaPartIV and BooleanCircuitsAndBitArithmetic were suppliers already. Part IV's *Needs:* lines cite nothing of this roadmap, so the new citations close no cycle.
- **Section check.** Output:
  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
  sections: 0 finding(s) against b567a3c0b4cc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Sign check.** The worker's `depgraph.sign_problems`, run on the README against the one at head, gives 0 problems in the changed lines and 0 in the whole README.
- **Citation resolver.** It lists only ExpanderGraphsPartII §§2.1 and 3.3 and ChernoffBoundsForBoundedSums §5.3, which are this package's three additions, as before. It does not check Mathlib names on this host, so I confirmed `Tuple.eq_sort_iff'` at the pin myself (Mathlib/Data/Fin/Tuple/Sort.lean:169).
- **Supplier additions.** Unchanged: `additions.json` and `additions/` were not edited.

## For the maintainer

- **Plan.** `design/plan.json` still lists BooleanCircuitsAndBitArithmetic §9.1 and §9.2 among the prerequisites of 7.4, and §9.2 among those of 12.1 and 13.1. Only its `gaps` list may change in this round. The README now cites ArithmeticTensorProductFormulaPartIV §4.2 there instead.
- **Agreement with the suppliers.** ArithmeticTensorProductFormulaPartIV's `## Downstream consumers` names this roadmap's use of its 4.2(ii), and this is now true. BooleanCircuitsAndBitArithmetic's consumers line for this roadmap reads "Layers 1 and 2" and stays true: §§1.3–1.5 and 2.1 are still used. The previous report's note that this roadmap does not cite Part IV's 4.2(ii) no longer holds.
- **Ownership.** Stable sorting on encoded sets with gate counts has one owner, ArithmeticTensorProductFormulaPartIV §4.2 (open head a9f7484). It rests on BooleanCircuitsAndBitArithmetic §§9.2–9.3 (open head 9cb6560). Nothing is stated here.
- **Ids and names.** No id or name of this roadmap changed.

## Beyond the filed text

- The Mathlib contract line for `Tuple.eq_sort_iff'`.
- The contract bullet for ArithmeticTensorProductFormulaPartIV §4.2(ii), with C_sort.
- The Conventions pointer from tips to Part IV's Conventions.

## Doubts about the filed text

- None.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Preamble, "Owned elsewhere": Part IV §4, stable sorting by keys and its circuits | Scope, "Left to other roadmaps"; supplier contracts, From …PartIV | cited: ArithmeticTensorProductFormulaPartIV §4.2(ii), which is where the board placed the filed "§4(ii)". This replaces the BooleanCircuitsAndBitArithmetic §§9.1–9.2 citation, which the round 1 repair had recorded as filed and which was not. The cited statement is the filed one. |
| Preamble, "Owned elsewhere": Part IV, Notation (tips and their poles) | Conventions, "Points and views" | cited: ArithmeticTensorProductFormulaPartIV, Conventions ("Points") |
| Preamble, "Owned elsewhere": Part IV §5 (Paid) | 0.5 | cited, as before; only the Check "Negative costs" is reworded |
| §7, Needs: Part IV §4 (the stable sorting permutation) | 7.4 | cited: ArithmeticTensorProductFormulaPartIV §4.2, as filed; uniqueness by Mathlib `Tuple.eq_sort_iff'` |
| §12, step 6 "stable sorting, Part IV §4(ii)" and Needs "Part IV §§2, 4, 5" | 12.1 | cited: ArithmeticTensorProductFormulaPartIV §4.2(ii), as filed |
| §13(b), "Part IV §4(ii)" and Needs "Part IV §§2–4, 6, 7" | 13.1 | cited: ArithmeticTensorProductFormulaPartIV §4.2(ii), as filed |
