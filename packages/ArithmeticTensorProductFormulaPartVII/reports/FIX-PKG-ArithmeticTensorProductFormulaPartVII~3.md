# FIX-PKG-ArithmeticTensorProductFormulaPartVII~3

Repair of the review REV-PKG-ArithmeticTensorProductFormulaPartVII~2 (head fa67883). It has one finding, F01 (P2), which re-raises F01 of the first round for Part VI; the review's text also calls it R01. It also has one small correction, C01, and no format note.

## F01 (P2) — applied

The finding is right. ArithmeticTensorProductFormulaPartVI is now an open roadmap pull request (#8020 at 29c6cc1), so the reason given last round no longer holds for it.

The same pattern now holds for Part IV. `roadmaps list` shows ArithmeticTensorProductFormulaPartIV as an open new-roadmap pull request (#8033 at 20ddbb3). It was not one when the last repair ran. So the repair covers both parts.

Old → new, on the *Needs* lines and in the Dependencies paragraphs only:
- `ArithmeticTensorProductFormulaPartVI 1.2` → `ArithmeticTensorProductFormulaPartVI §1.2`
- `ArithmeticTensorProductFormulaPartIV 4.2(iv)` → `ArithmeticTensorProductFormulaPartIV §4.2(iv)`
- 240 ids in total: 122 for Part VI and 118 for Part IV, on 46 lines.

Nothing else changed in those lines. A diff with every `§` stripped is empty.

Kept as they were:
- The two citations of `ArithmeticTensorProductFormulaPartV 6.1` (the *Needs* line of 11.2 and the Layer 11 Dependencies) keep the bare form. Part V is still neither on main nor an open pull request: `roadmaps resolve` reports "no roadmap ArithmeticTensorProductFormulaPartV on main or in an open pull request". The previous repair's reason stands for these two.
- Bare ids occurred only on *Needs* lines and in Dependencies paragraphs. The prose already used `§`.

Evidence:
- **Section check.** It now reads both parts at their heads, "ArithmeticTensorProductFormulaPartIV (#8033 at 20ddbb3); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1)", with 0 findings. So all 240 ids resolve to headings there.
- **Part IV at #8033.** Every cited id is a heading: 1.1, 1.2, 2.1, 2.2, 3.1, 3.3, 4.2, 6.1–6.4, 8.1, 9.1, 9.4, 10.1–10.3. The clauses used say what this roadmap uses:
  - §1.2(i): Large_k is closed under conjunction and monotone.
  - §2.1(i)–(iii), (v), (vi): (vi) is `2^i·a ≈_n 0` for a coefficient of m bits and |i| ≥ n + m.
  - §2.2(i)–(v): the cut, transfer, products, one-term families and sums.
  - §4.2(iv): batched lookup.
  - §8.1(F): its status names "ArithmeticTensorProductFormulaPartVII §11.1".
  - §9.4: Deploy at every scale.
  - §10.3(f): Offers(M, D, N, L, H, B), whose B is the tax of the Conventions.
  - Its list of consumers names this roadmap with the same ids.
- **Part VI at #8020.** The headings 1.1–1.5, 2.3, 2.5–2.7, 3.1–3.8, 6.1, 7.1 and 7.4 are present, with the titles the citations assume. Its consumer lines name this roadmap for the press under (M).

## Small corrections

- **C01 — applied.** The sentence "A tree on bits is not a comparison tree." is replaced in both places where it stood: the scope paragraph on decision trees in the README, and the last bullet of `additions/dtc-decision-trees-with-values.md`. The new text says:
  - on the variables Fin n × Fin n the correspondence is one to one on trees, and what differs is the inputs;
  - an input that comes from no order of the items, such as one whose bits at (0, 1) and (1, 0) are both 1 (n ≥ 2), is an input of the §1.5 trees and of no comparison tree;
  - a tree over other variables is no comparison tree. The README gives "the bits of an inbox" as the example.

  I left "inbox" out of the supplier's unit, because DecisionTreeComplexity does not define it. No other sentence of the folder had this wording.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| C01: one to one on trees over Fin n × Fin n | trees of depth ≤ 1 with values in a one-element set, n = 2; the map node (i, j) l r ↦ node (i, j) with t₀ = r, t₁ = l (`TauCeti.CompTree` has `leaf a` and `node (i j : Fin n) (l r)`) | 1 + n² = 5 trees on each side; the map has inverse node (i, j) t₀ t₁ ↦ node i j t₁ t₀ | bijection | sentence states it |
| C01: an input from no order | n = 2, y(0, 1) = y(1, 0) = true; n = 1, y(0, 0) = true | the first needs x 0 < x 1 and x 1 < x 0; the second needs x 0 < x 0; neither holds for any x into a linear order | no comparison tree sees these inputs; the example needs n ≥ 2, which the sentence says | none further |
| C01: orientation (recomputed) | t = node 0 1 (leaf a) (leaf b), x = (5, 3) and (3, 5) | (5, 3): CompTree gives b, cost 1; the image at y(0, 1) = [5 < 3] = false takes t₀ = r = leaf b, cost 1. (3, 5): a and 1 on both sides | agree | none |
| C01: other variables | V = Fin 3 (bits of a word), a node querying variable 0 | 0 is not a pair (i, j) | no comparison tree | none |
| F01: signed form | Part IV and Part VI ids, 240 occurrences | section check against the two heads: 0 findings; depcheck: 0 problems; bare Part V 6.1 kept, 2 occurrences | resolves | lines changed |

No target statement changed, and no Check or worked example uses an object that changed.

## Supplier citations of the changed sections

The changed sections are every section whose *Needs* line or Dependencies sentence carries a Part IV or Part VI id. The change is the sign only.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 3.3, 1.4, 10.4 | ArithmeticTensorProductFormulaPartIV §6.1 | yes, #8033 | yes | pages, exteriors, scratches |
| 1.2, 1.3, 2.1, 2.2, 2.4, 8.4, 10.3 | ArithmeticTensorProductFormulaPartIV §9.1 | yes, #8033 | yes | processors, dictionaries, jobs, tasks |
| 1.3, 1.4, 3.4, 3.5, 8.3, 10.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes, #8033 | yes | (i)–(iii), (v), (vi) as used |
| 1.3, 3.1, 3.4, 3.5 | ArithmeticTensorProductFormulaPartIV §3.1 | yes, #8033 | yes | encodings, Gates |
| 1.3, 1.4, 8.4, 10.3 | ArithmeticTensorProductFormulaPartIV §3.3 | yes, #8033 | yes | cost rules |
| 1.4, 3.1, 8.5, 9.1, 9.2 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, #8033 | yes | scales and their relations |
| 9.4, 9.5, 11.1, 11.2 | ArithmeticTensorProductFormulaPartIV §1.2 (and §1.2(i)) | yes, #8033 | yes | Large_k, (i) conjunction and monotonicity |
| 4.1, 4.3, 6.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes, #8033 | yes | Bal, (i)–(v) |
| 7.3, 8.1 | ArithmeticTensorProductFormulaPartIV §4.2(iv) | yes, #8033 | yes | batched lookup |
| 3.5, 9.1, 10.3, 10.4 | ArithmeticTensorProductFormulaPartIV §6.3 | yes, #8033 | yes | prepared networks, unlanings |
| 10.4 | ArithmeticTensorProductFormulaPartIV §§6.2, 6.4 | yes, #8033 | yes | plans; Feedback |
| 11.1 | ArithmeticTensorProductFormulaPartIV §8.1 | yes, #8033 | yes | the class (F), its status naming 11.1 |
| 10.4, 10.5, 11.1, 11.2 | ArithmeticTensorProductFormulaPartIV §9.4 | yes, #8033 | yes | Deploy at every scale, the deployment class |
| 4.1, 4.2, 4.3, 8.5, 9.1, 9.2, 9.4, 9.5 | ArithmeticTensorProductFormulaPartIV §§10.1–10.3 | yes, #8033 | yes | quotes; keys, forms; Offers and the stamp class |
| 3.2, 3.4, 3.5, 6.1, 7.4 | ArithmeticTensorProductFormulaPartVI §§1.2, 1.3 | yes, #8020 | yes | frames, fabrics; load and potential, 1.3(i), (ii) |
| 7.2, 7.4 | ArithmeticTensorProductFormulaPartVI §1.4 | yes, #8020 | yes | mixedness |
| 7.1, 7.3, 7.4, 7.5 | ArithmeticTensorProductFormulaPartVI §§1.5, 2.6, 2.7 | yes, #8020 | yes | repacking, dispersion, banks |
| 7.1 | ArithmeticTensorProductFormulaPartVI §§2.3, 2.5, 3.1, 3.4 | yes, #8020 | yes | mixers, the deck, shapes, stencils |
| 4.1–4.3, 5.1, 6.1, 7.2, 8.3 | ArithmeticTensorProductFormulaPartVI §§3.1–3.7 (as listed per section) | yes, #8020 | yes | markets to outcomes |
| 8.5, 9.1, 9.4, 9.5, 11.1 | ArithmeticTensorProductFormulaPartVI §3.8 | yes, #8020 | yes | soundness, strategies, the strategy class |
| 11.2 | ArithmeticTensorProductFormulaPartVI §6.1 | yes, #8020 | yes | 𝒞-meshes |
| 9.5, 11.2 | ArithmeticTensorProductFormulaPartVI §§7.1, 7.4 | yes, #8020 | yes | (M); strategies from meshes |
| 11.2 | ArithmeticTensorProductFormulaPartV 6.1 (unchanged, bare) | board design only | yes (design read in the first rounds) | not a pull request; kept bare |

## Checks

- **Elaboration.** `lake env lean packages/ArithmeticTensorProductFormulaPartVII/Suggested.lean` from the content checkout gives exit 0 and no output.
  - The file declares nothing and is unchanged, so there is no `#check @name` to compare.
  - `additions/dtc-decision-trees-with-values.lean` is unchanged. Only the prose of the `.md` unit changed.
- **Dependency check:** `depcheck: 85 roadmaps, 341 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Section check:**
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at 20ddbb3); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)`
  - `sections: 0 finding(s) against 48ef728b06c1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- **Citations (`roadmaps resolve`, index of 2026-12-23T00:12Z):** two leads remain, ArithmeticTensorProductFormulaPartV §6.1 and ArithmeticTensorProductFormulaPartIX §2.2. Both are parts that exist only on the board.
  - The former lead ArithmeticTensorProductFormulaPartIV §2.2 now resolves.
  - No Lean name is found nowhere.
- **Form of the added text.** No line of the `.md` unit, the `.lean` unit or `Suggested.lean` is longer than 100 characters. The added text contains no gap wording and no HTML comment.

## For the maintainer

- The human question in the review's last section ("Parts IV and V are still board designs") now concerns Part V only, and only its two citations: the *Needs* line of 11.2 and the Layer 11 Dependencies. Once ArithmeticTensorProductFormulaPartV is a roadmap pull request, `§` goes before those two ids.
- With the signs in place, this package depends on two open pull requests through its section citations: ArithmeticTensorProductFormulaPartIV and ArithmeticTensorProductFormulaPartVI. Both are earlier in the merge order.
- No id or name that another roadmap cites changed. The DecisionTreeComplexity §1.5 unit keeps its id, title and declarations. Only its last bullet's final sentence was rewritten.

## Beyond the filed text

- The rewritten comparison-tree sentence: the one-to-one correspondence on Fin n × Fin n, and inputs from no order. It appears in the scope and in the DecisionTreeComplexity §1.5 unit. The filed text says nothing about comparison trees.

## Doubts about the filed text

None new.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §§1–11 (their Needs on "Part IV §…" and "Part VI §…") | the *Needs* lines and Dependencies of 1.1–11.2 | reworded, as in earlier rounds (filed ids mapped to the parts' own ids); this round adds only the section sign before the Part IV and Part VI ids; Part V stays bare |
| §2 (the addition to DTC §1.1) | DecisionTreeComplexity §1.5, its last bullet | reworded: the comparison-tree sentence is restated (C01); the statements (a)–(c) are unchanged |
