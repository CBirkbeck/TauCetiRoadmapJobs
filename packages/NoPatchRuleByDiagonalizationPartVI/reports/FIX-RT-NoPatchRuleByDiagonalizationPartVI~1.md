# Repair round FIX-RT-NoPatchRuleByDiagonalizationPartVI~1

The two red-team passes of round 1 (a and b) each raise one finding, and it is the same finding. The unit this package adds to SymbolicMethodAndCombinatorialClasses carries the id 6.5, which that roadmap on main already uses. The package gate refused the same id. Both are settled by one renumbering to 6.6.

The small corrections and format notes were applied, except b/C01 and b/C02, which are disputed below. a/N02 was applied by putting every section on one rule: what a Comparison or Uses paragraph cites does not go on a Needs line.

## RT-NoPatchRuleByDiagonalizationPartVI~1a/F01, RT-NoPatchRuleByDiagonalizationPartVI~1b/F01 (P2) — applied

Old → new: the unit `additions/noncrossing-split.md` changes from `### 6.5 A triangle on every pair …` to `### 6.6 …`. The `additions.json` record changes from `"id": "6.5"` to `"6.6"`. The docstring of `additions/noncrossing-split.lean` changes from "6.5 Splitting" to "6.6 Splitting". In the README, "SymbolicMethodAndCombinatorialClasses §6.5" becomes "§6.6" at all six places: 3.2(a), the route of 3.2, its Route detail, the Dependencies of Layer 3, Scope and ownership, and the supplier contract. In `design/plan.json`, the `gaps` entry's section now reads "§6.6, after §6.5" and its detail's heading is 6.6.

Evidence: on main, Layer 6 of `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/README.md` ends with `### 6.5 Two-row tableaux and Dyck words`, followed by `### Dependencies`. That README contains no "6.6" anywhere, so 6.6 is the next free id. The unit's form, a `###` heading like the last unit, is unchanged, and so are its statement, route and Checks.

## RT-NoPatchRuleByDiagonalizationPartVI~1b/C01 (small correction) — disputed

The correction asks that the Needs lines of 3.1 and 3.2 cite `AlmostPeriodicityAndBohrSets §5.6` and `SymbolicMethodAndCombinatorialClasses §6.6` instead of the layer with the unit's title.

I tested it on a scratch copy of the README that has exactly those two Needs lines and ran the section check. It returned:

    UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:241: AlmostPeriodicityAndBohrSets §5.6: not in the README
    UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:269: SymbolicMethodAndCombinatorialClasses §6.6: not in the README
    sections: 2 finding(s) against b25317fa05fd (… UNRESOLVED … block)

The check writes this README over a clone of main and applies no supplier addition. So a Needs line that cites a unit's id is a blocking defect until the unit is on main.

The ids themselves stand, with their titles, in 3.1(a), 3.2(a), the routes, the Layer 3 Dependencies, Scope and the supplier contracts. The package check needs `<Supplier> §<id>` in those places. The Needs lines can take the ids once the units are on main.

## RT-NoPatchRuleByDiagonalizationPartVI~1b/C02 (small correction) — disputed

The correction asks to add, to the Needs lines, the sections cited only in Comparison or Uses paragraphs:

- for 1.1: ArithmeticTensorPricesPartII §8.1;
- for 3.1: AlmostPeriodicityAndBohrSets §5.3;
- for 3.2: Tau Ceti `TauCeti.NestedOrDisjoint`;
- for 5.4: NoPatchRuleByDiagonalization §5.2 and PlanarPricesInPositiveCharacteristic §3.2.

This is not done. A Needs line lists what a section's statement and route need, so that the section is scheduled only behind its prerequisites. Remarks and consumer notes belong outside it. None of these citations is used by a statement or a route:

- **1.1.** Its Comparison says where CR is used: it is the hypothesis of ArithmeticTensorPricesPartII §8.1(b), and the first step of §8.1's route. That is a consumer note. Listing §8.1 would schedule the definitions of 1.1 behind the section that states the failure of the two-error crossing rule.
- **5.4.** Its Uses paragraph says what is built on 5.4(b). NoPatchRuleByDiagonalization §5.2, "The patch rule fails in every reading", has the Needs line "3.2, 3.4, 4.2, 4.3, 5.1; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.5" at its open head. Listing it would put the headline 5.4 behind the whole diagonal argument, which consumes 5.4 and is not its prerequisite. The same holds for PlanarPricesInPositiveCharacteristic §3.2, the residue counterpart.
- **3.1 and 3.2.** Their Comparisons describe a sibling's route (Chang's lemma) and a reading in laminar families. Neither the routes nor the statements use them. Listing AlmostPeriodicityAndBohrSets §5.3 would hold 3.1, and through 4.2 the headline chain, behind Chang's lemma.

The one exception was 2.2: its Needs line listed NoPatchRuleByDiagonalizationPartII §§2.3 and 2.6, used only by its Comparison, whose own text says "the route does not pass through that form". That exception is what a/N02 pointed at. It now follows the same rule (below). Every one of these citations stays in its Comparison or Uses paragraph and in `## Exact supplier contracts`, each marked there as for the comparison only.

## Small corrections and format notes applied

- **a/C01 and b/C03.** `twoErrorCrossingRule_imp_patchRule` is deleted from `Suggested.lean`. In scratch I checked that it is the term `crossingRule_imp_patchRule (crossingRule_iff_twoErrorCrossingRule.mpr hCR) K L H hL hH`: the `example` elaborates. 5.4(d) stays a README target with its route "By 1.1(a) and (b)". The README's Formal statements bullet and the "Lean:" sentence of 5.4 now say that (d) is that composition and is not stated in `Suggested.lean`, and the module docstring says the same.
  - Following b/C03's second option, 5.4(b) (the filed headline) stays. Its docstring now says it is the case of `crossingRule_imp_patchRule_darts` for stubs and L, H > 2M. In scratch, the derivation `(crossingRule_imp_patchRule_darts hCR K L H).mono fun _ hw V _ hV G ρ hρ s hs leg hinj _ => hw V hV G ρ hρ s hs leg hinj` elaborates.
- **a/N01.** The layer comments of `Suggested.lean` now carry the README's titles:
  - "Layer 2: Networks, decoders and decodable tables";
  - "Layer 3: Signed representatives and interval trees";
  - "Layer 4: Webs, polygons and uncrossing".
- **a/N02.** One rule for all sections: what a Comparison or Uses paragraph cites is not on the Needs line. The 2.2 Needs line changes from "NoPatchRuleByDiagonalizationPartII §§1.2, 1.3, 2.3 and 2.6" to "§§1.2 and 1.3". The Layer 2 Dependencies sentence drops "with NoPatchRuleByDiagonalizationPartII §§2.3 and 2.6 for its Comparison".
  - The route of 2.2 uses only PartII §1.2(b), §1.3, §1.3(b), §1.3(c) and NoPatchRuleByDiagonalization §2.1(a).
  - The citation of §§2.3 and 2.6 stays in 2.2's Comparison, in Scope and in the supplier contract ("for the Comparison of 2.2 only").
  - Pattern search over all 15 Needs lines: 1.1, 3.1, 3.2 and 5.4 already followed the rule. The PlanarPricesInPositiveCharacteristic §2.3 on the lines of 4.2, 4.3 and 4.4 is used in stated claims (4.2(b) "thin in the sense of", "In particular … §2.3(a)/(e) holds"), so it stays.
- **b/N01.** The docstring of `TwoErrorCrossingRule` now says that ArithmeticTensorPricesPartII states the same rule on coordinate tensors, under the name CrossingRule of its own namespace. In this file that name is the rule on labels of README 1.1, equivalent to it by 1.1(a).
  - I checked this at the open head of ArithmeticTensorPricesPartII. Its `Suggested.lean` has `def CrossingRule` at line 620: the rule of ArithmeticTensorPrices 5.1 on `crossingTensor`, with `C : ℕ`.
  - The difference from `C : ℤ` here is immaterial: every clause is monotone in C, so a negative C that works may be replaced by 0.

## Checks

- **Elaboration.** `lake env lean packages/NoPatchRuleByDiagonalizationPartVI/Suggested.lean` (run from the content checkout) gives no error and five warnings "declaration uses `sorry`", at lines 159, 384, 408, 441 and 455. These are the five theorems that remain: `crossingRule_iff_twoErrorCrossingRule`, `Polygon.isThin_eval`, `Polygon.straighten`, `crossingRule_imp_patchRule` and `crossingRule_imp_patchRule_darts`. No `TauCeti.*` module is imported.
- **`#check @` comparison.** I put `#check @name` for all 48 remaining declarations, plus the deleted one, in one scratch copy and elaborated it once.
  - The 48 elaborate with the same types as in the job's `signatures.md`: no binder is lost, and only docstrings changed.
  - The deleted name gives "Unknown identifier", as intended.
  - `crossingRule_imp_patchRule` keeps `hL`, `hH`, `0 < s`, `Function.Injective leg` and the stub hypothesis. `crossingRule_imp_patchRule_darts` has no `hL`, `hH` or stub hypothesis, matching README 5.4(b) and (c).
- **Dependency check:** `depcheck: 80 roadmaps, 298 edges, 0 problem(s)`. There is no UPWARD and no CYCLE line.
- **Section check:**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalization (#7807 at 665c444); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
      sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Stale names.** A search of the README, `Suggested.lean`, `additions.json`, `additions/`, `sources.toml` and `metadata.toml` finds no `twoErrorCrossingRule_imp_patchRule` and no `§6.5`. No machine path appears in any edited file.

## Gate failure: additions.json noncrossing-split

The unit is now numbered 6.6: in `additions.json`, in the heading of `additions/noncrossing-split.md` and in the docstring of `additions/noncrossing-split.lean`. It is cited as `SymbolicMethodAndCombinatorialClasses §6.6` in 3.2(a), the route and Route detail of 3.2, the Dependencies of Layer 3, Scope and ownership, and the supplier contract. The `gaps` entry of `design/plan.json` names §6.6 after §6.5.

On main, Layer 6 of that supplier ends at `### 6.5`, and its README mentions no 6.6, so 6.6 is the id the worker gives. The other unit, `dissociated-size` (AlmostPeriodicityAndBohrSets §5.6), is unchanged: Layer 5 there ends at `### 5.5` on main, and the README mentions no 5.6.

## Adversarial pass on what changed

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Unit 6.6, splitting (statement unchanged, id only) | every pairwise non-crossing D of pairs 0 ≤ i < j ≤ 6, and every (a, b) with a + 2 ≤ b ≤ 6 that crosses no member of D (script) | 25,216 sets and 164,992 cases; the route's m (largest with m = a + 1 or (a, m) ∈ D) splits in 164,992 of 164,992; some m splits in all | holds; the unit's Check counts are reproduced | id 6.5 → 6.6 |
| Unit 6.6, its Check | D = {(0, 3)}, (a, b) = (0, 5) | candidates are m = 1 and m = 3. At m = 3, (0, 3) and (3, 5) cross nothing (3 < 3 fails). At m = 1, (1, 5) crosses (0, 3), since 0 < 1 < 3 < 5 | holds | none |
| Unit 6.6, degenerate case | (a, a + 1) | no integer strictly between a and a + 1 | a + 2 ≤ b is needed, as its negative control says | none |
| 5.4(d) as a composition | `crossingRule_imp_patchRule (crossingRule_iff_twoErrorCrossingRule.mpr hCR) K L H hL hH` against the deleted signature | elaborates in scratch | (d) asks nothing beyond 1.1(a) and 5.4(b) | Lean declaration deleted; README target kept |
| 5.4(b) as a case of 5.4(c) | drop hL, hH and the stub hypothesis, then `Filter.Eventually.mono` | elaborates in scratch | the docstring sentence is true | docstring only |
| TwoErrorCrossingRule against ArithmeticTensorPricesPartII's CrossingRule | C = −1 against C = 0. A = 0 with no term. A ≥ 1 and w ≥ 1 with no term | Every clause is monotone in C (\|e\| ≤ Cw, 2^(Cw)), so a working C < 0 gives C = 0. At A = 0 the empty sum works (g = indicator). At Aw ≥ 1, \|1 − 2^(Aw)g\| ≤ 2^(−Aw) has no Gaussian-integer solution g | the same rule up to the encoding of indices | docstring only |
| 2.2 without PartII §§2.3, 2.6 on Needs | the route steps (a)(i), (a)(ii), (b), (c) | they use PartII §1.3, §1.3(b), (c), §1.2(b), NoPatchRuleByDiagonalization §2.1(a), and §3.2 for pieces | nothing in the statement or route uses §§2.3 or 2.6 | Needs and Dependencies |

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | NoPatchRuleByDiagonalization §2.1 | open head, `### 2.1 Flows and the area identity` | yes | boundary sums (a), Disk |
| 2.2 | NoPatchRuleByDiagonalization §3.2 | open head, `### 3.2 The patch rule in a reading` | yes | rules, smallness, pieces |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.2 | open head, `### 1.2 Flows with boundary a list` | yes | (a), (b) |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.3 | open head, `### 1.3 Renaming and joining port maps` | yes | renaming, joins (b), (c) |
| 3.2 | SymbolicMethodAndCombinatorialClasses Layer 6 (the unit §6.6) | this package's addition; 6.6 is free on main | yes, the unit states the splitting used in 3.2(a) | id renumbered |
| 3.2 (unit 6.6) | SymbolicMethodAndCombinatorialClasses 6.1 | main, `### 6.1 Triangulations` | yes | `Polygon.Crosses` and triangulations |

## For the maintainer

- `design/plan.json` still says "§6.5 (addition at the end of Layer 6)" in its `suppliers` list. This brief lets me edit only the `gaps` list, which now says §6.6. The worker or the next design edit may align the `suppliers` entry.
- `twoErrorCrossingRule_imp_patchRule` no longer exists in this roadmap's `Suggested.lean`. No other roadmap or package cites it: a search of the board's other packages finds nothing, and `roadmaps grep --fixed` prints "no match on main or in any open roadmap pull request".
- 2.2 is now scheduled without NoPatchRuleByDiagonalizationPartII §§2.3 and 2.6.

## Beyond the filed text

Nothing new this round: no target, Check, source or supplier section was added. The changes are an id, a Needs-line item removed, one Lean declaration removed whose README target stays, and docstring sentences.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 Square terms and the crossing rule | 1.1 | same. Only the docstring of `TwoErrorCrossingRule` (the restated rule of ArithmeticTensorPrices §5.1) gained a sentence |
| §2 Networks, grafting and pieces | 2.1, 2.2 | reworded. Filed Needs "Part II §2 (comparison)" was carried as NoPatchRuleByDiagonalizationPartII §§2.3 and 2.6. It now stands in 2.2's Comparison and the supplier contracts, not on the Needs line, because it is a comparison only. Statements are the same |
| §6 Non-crossing chords and interval trees | 3.2, and the unit SymbolicMethodAndCombinatorialClasses §6.6 | moved. The filed "addition to SymbolicMethodAndCombinatorialClasses §6.1" is the new section at the end of that roadmap's Layer 6, now with the free id 6.6 (6.5 is taken on main). Statement and route are the same |
| §14 Masks and the step from the crossing rule to the patch rule | 5.4 | same. Filed (a) and (b) are unchanged; the docstring of (b) gained a sentence. 5.4(d), an addition beyond the filed text, stays a README target and is no longer restated in `Suggested.lean` |
