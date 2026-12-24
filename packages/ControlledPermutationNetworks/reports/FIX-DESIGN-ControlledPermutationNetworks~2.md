# FIX-DESIGN-ControlledPermutationNetworks~2

Repair of the design after the review REV-DESIGN-ControlledPermutationNetworks (one finding F01, small corrections C01–C02, format notes N01–N03). Files changed: `packages/ControlledPermutationNetworks/design/README.md` and `packages/ControlledPermutationNetworks/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

The second Check of 6.1 was false for X empty. With X = ∅, S × X is empty, Sym(S × X) is trivial, so P_a = P_b = 1, and that family is a selected move with A′ = ∅, so a word of length 1.

Old → new (README 6.1, second Check): "For A = {a, b}, the family … is no word of length 1: a selected move takes at most one value other than 1, …" → "For A = {a, b} and X nonempty, the family … is no word of length 1: g ↦ g × id_X is injective (2.3), so P_a and P_b are distinct and both different from 1, while a selected move … . For X empty, Sym(S × X) is trivial, P_a = P_b = 1, and the family is a selected move with A′ = ∅." The X-empty case is kept as a negative control. In `design/plan.json`, the test "two moves" of 6.1 now reads "for X nonempty, two distinct nontrivial values make no word of length 1".

Pattern search: every other use of g ↦ g × id_X was checked. Those are 2.3 (injectivity already stated "when X is nonempty"), the third bullet of 6.1 (carrying words, true for every X), the route of 6.2 and 7.3. None of them uses injectivity. The 6.2 Check already treats S empty.

## C01 (small correction) — applied

The count is right: 72 pairs (I, g), 67 distinct permutations, all even. The computation is below. README 4.1, second Check: "Every one of the 3·24 permutations … is even" → "The 24 permutations of Bits({1, 2, 3}) acting within each of the three sets of two bits, 67 permutations in all, are even. The three groups meet pairwise in the group of order 2 of the permutations acting within the common bit, and all three in the identity: 3·24 − 3·2 + 1 = 67." The test "two of three bits" in plan.json was changed to match.

## C02 (small correction) — applied

README 3.3, second Check: "The count 8(k − 3) is wrong below k = 5: it is 0 at k = 3, … For k = 4 the count 8 is attained by another word" → "The construction does not give 8(k − 3) below k = 5: at k = 3 that count is 0, while a word of no gates is the identity; at k = 4 the construction gives 10, while the count 8 is attained by another word: …". The plan.json test of 3.3 ("8(k − 3) is 0 at k = 3; for k = 4 the word (AB)² of 8 gates is the C⁴-NOT") was already accurate and is unchanged.

## N01 (format note) — applied

Summary: "through the planned ExtractionOfGaussianFlags family" → "through the ExtractionOfGaussianFlags family". The plan's `summary` field does not have the word.

## N02 (format note) — applied

I took the second option the note offers, because the comparison needs nothing that 5.5 proves. It is the explicit inequality (h² − h + 4)·2^(h−2) − 1 > h·2^h − 2^h + 1 for h ≥ 3, which is arithmetic. Adding §5.5 to the Needs line would make 8.1 wait on 5.4 and 1.2 for no reason. Third bullet of 8.1: "more than the h·2^h − 2^h + 1 of 5.5 for h ≥ 3 and equal to it for h = 2" → "more than h·2^h − 2^h + 1 for h ≥ 3 and equal to it for h = 2; that number is the count of the normalised network of 5.5, quoted for comparison only". This matches how ComparisonSortingAndSelection §4.3 is handled in the same bullet list. The Needs line and the plan prerequisites are unchanged.

## N03 (format note) — applied

Layer 5 Dependencies: "5.5 uses 5.4, …, 5.7 uses 5.3 and 5.8 uses 5.3 and 5.7" → "5.5 uses 5.2 and 5.4, …, 5.7 uses 5.2 and 5.3, and 5.8 uses 5.2, 5.3 and 5.7". I added `Nat.card_perm` (from the Needs line of 5.6) to its Mathlib list.

Same fix elsewhere: I compared every layer's Dependencies paragraph with all of that layer's Needs lines.
- Layer 2 adds "within the layer, 2.2 and 2.3 use 2.1".
- Layer 3 adds "within the layer, 3.3 uses 3.1 and 3.2".
- Layer 4 now says 4.3 uses 2.2 and 4.4 uses 1.1. Its Mathlib list adds `Matrix.TransvectionStruct`, `Matrix.toLin'` (4.2), `Nat.card_perm` and `Real.logb` (4.5).
- Layer 7 adds `CharP` (7.1).
- Layers 1, 6 and 8 already agreed with their Needs lines.

No Needs line changed.

## Other change (form)

The gate's TeX scan (`gates.scan_tex_residue`) flagged an older line, the Check of 1.2: "lies in P_{0,5}". It now reads "lies in P_({0, 5})", the README's notation for P_I (as in P_(I∪J)). The mathematics is unchanged.

## Adversarial pass on the changed text

All values below were computed in this round, by an exhaustive script over all bit strings or by hand as shown.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.1 Check, X nonempty | X a point, S = {1, 2, 3}, g_a = (1 2), g_b = (1 3) | P_a ≠ P_b, both ≠ 1. A selected move has values in {g × id_X, 1}, so two values ≠ 1 force P_a = P_b = g × id_X: contradiction. A controlled permutation gives P_a = P_b: contradiction | not a word of length 1 | hypothesis "X nonempty" added |
| 6.1 Check, X empty | X = ∅, any S, A = {a, b} | S × X = ∅, so Sym is trivial and P_a = P_b = 1 = the selected move with A′ = ∅, a word of length 1 | the old Check failed here | recorded as a negative control |
| 6.1 Check, small scratch | \|S\| ≤ 2 | Sym(S) has at most one element ≠ 1, so no distinct nontrivial g_a, g_b exist | vacuous, no error | none |
| 6.1 Check, first sentence | X = ∅ and X nonempty | P_a = g × id_X for all a is the selected move with A′ = A in both cases | true | none |
| 4.1 Check | the three two-element I ⊆ {1, 2, 3}, all 24 g each | 72 pairs, 67 distinct permutations, set of signs {+1}. P_{1,2} ∩ P_{1,3}: bit 3 is fixed by the first, bit 2 by the second, and the new bit 1 depends only on bits {1, 2} and on bits {1, 3}, hence only on bit 1. So the intersection is P_{1} = {1, NOT of bit 1}, of order 2. Total 3·24 − 3·2 + 1 = 67 | true | count corrected |
| 3.3 Check, k = 3 | 5 bits | 8(k − 3) = 0; the C³-NOT moves the 4 strings with v_1 = v_2 = v_3 = 1, so it is not the empty word | the count fails at k = 3 | wording |
| 3.3 Check, k = 4 | 6 bits, A = Toffoli of t by b, v_1; C = of b by t, v_2; D = of t by v_3, v_4; B = CDC | By hand: B toggles t by v_3v_4 and b by v_2v_3v_4. ABAB adds v_1(b + v_2v_3v_4) + v_1 b = v_1v_2v_3v_4 to t and restores b. Script: (AB)², 8 gates, equals the C⁴-NOT with b restored on all 64 strings. The construction gives 2·4 + 2·1 = 10 | count attained at k = 4, not by the construction | wording |
| 8.1 third bullet | h = 2, 3, 4 | (h² − h + 4)·2^(h−2) − 1 = 5, 19, 63; h·2^h − 2^h + 1 = 5, 17, 49. The difference is 2^(h−2)(h² − 5h + 8) − 2 = 0, 2, 14. For h ≥ 3, h² − 5h + 8 ≥ 2 and 2^(h−2) ≥ 2, so the difference is ≥ 2 | true; uses no input from 5.5 | comparison marked as such |
| 1.2 Check (notation) | toggle of bit 0 controlled by bit 5 on W = ℕ | (B1): only bit 0 changes. (B2): the change is read from bit 5 | in P_({0, 5}) | notation only |
| Dependencies paragraphs | all 31 sections' Needs lines against the 8 paragraphs | 4 section edges and 7 Mathlib names were missing (listed under N03) | now agree | N03 |

## Checks

Dependency check (`gate --candidate … --only ControlledPermutationNetworks`), after the last edit:

```
candidate: ControlledPermutationNetworks is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 109 roadmaps, 496 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

Section check (`gate --sections … --name ControlledPermutationNetworks`), after the last edit:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan validation: `validate_plan(plan, "ControlledPermutationNetworks")` returns `[]`, and `design_summary` gives "design of ControlledPermutationNetworks: 8 layers, 31 targets, 50 tests, 0 gaps". These are unchanged. The README residue scans (`scan_process_residue`, `scan_tex_residue`, `scan_latex`) return no hits.

The citations of the changed section 8.1 are unchanged. I re-read the one its edited bullet names:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.1 | ComparisonSortingAndSelection §4.5 | yes, on main (`### 4.5 Odd–even merge sort`) | yes: (k² − k + 4)·2^(k−2) − 1 comparators for k ≥ 2 | wording around the comparison with 5.5 only |

## For the maintainer

- No id, heading or Lean name changed. No consumer's citation is affected.
- No source was fetched or added, and `sources.toml` is unchanged. The review's question on Waksman's count (5.5) is for the humans and needed no change here.
- Ownership: the round adds no construction, so no new ownership search was needed.

## Beyond the filed text

- 6.1: the X-empty negative control in the second Check, and the reason (injectivity of g ↦ g × id_X for X nonempty, 2.3).
- 4.1: the count 67 and how the three groups meet, in the second Check.

## Doubts about the filed text

None new.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §3 Check ("every permutation of Bits({1, 2, 3}) acting within a set of two bits is even") | 4.1, second Check | same claim; the design's count is corrected to 67 (C01) |
| §6 Check (the k = 3, 4 boundary) | 3.3, second Check | reworded (C02); same values |
| §7 preamble (gate families, words) | 6.1 | same statement; only the design's own Check changed (F01) |
| §9(a) | 8.1 | reworded: the comparison with the count of 5.5 is marked as a quotation (N02); same statement |
| Why it matters (end goal) | Summary, first paragraph | reworded: "planned" dropped (N01) |
