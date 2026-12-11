# Review of CFSGBasicProperties (pull request #4856 at e022175)

**Verdict:** accepted

**Summary.** An incremental re-review of the 72 lines changed since `1aad0c0`: two lines of the README (§4.2) and the generated progress and status files that came in with the merge of `main`. §4.2 now names `TauCeti.CosetTable.index_eq_iff_injective`, which the pinned Tau Ceti declares and which states the equality case the sentence describes, so the previous small correction is repaired. Accepted: no finding; one small correction (the description does not mention the §4.2 change) and one format note in untouched text, neither blocking; nothing is left for a human to decide.

## C01 — The description does not say that §4.2 of CFSGBasicProperties now names another Tau Ceti declaration

A reader of the description expects this roadmap to change only by the new §8.5 and its list entries: the sentence beginning "The other changes to suppliers are entries added to their own lists" enumerates the remaining supplier edits roadmap by roadmap and does not list this one. At this head the coset-table bullet of §4.2 (line 613) and the *Needs:* line of §4.2 (line 639) read `TauCeti.CosetTable.index_eq_iff_injective` where `main` reads `TauCeti.CosetTable.index_eq_of_check`.

A sentence after that enumeration would do, for example: "In CFSGBasicProperties, §4.2 names `TauCeti.CosetTable.index_eq_iff_injective`, the declaration of the pinned Tau Ceti for the equality case of the coset-table bound, where on `main` it names `TauCeti.CosetTable.index_eq_of_check`, which the pin does not declare; the statement of §4.2 is unchanged."

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry, in a separate pull request if you prefer?

## Previous findings

The previous report (of `1aad0c0`) had no finding; its remarks were one small correction and one format note.

- C01 (previous) — repaired: "`[G : L] = k` when the named cosets are distinct (`TauCeti.CosetTable.index_le`, `TauCeti.CosetTable.finiteIndex`, `TauCeti.CosetTable.index_eq_iff_injective`)", and the same name in the *Needs:* line of §4.2; no new problem in the README. The description does not mention it (C01 above).
- N01 (previous) — not repaired: no Bourbaki entry in the References; untouched text, repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.2 coset-table equality against Tau Ceti `TauCeti.CosetTable.index_eq_iff_injective` | pin statement; `k = 1`; `k = 2` with both points naming the coset of `1` | pin: generators generate, table checks, relators hold, words in `H` ⟹ `H.index = k ↔` point map injective. `k = 1`: injective, index `≤ 1` and finite, so `1 = 1`. Non-injective `k = 2`: index `1 ≠ 2` | README's "`= k` when the named cosets are distinct" is the reverse direction, under the bullet's hypotheses | none |
| §4.2 coset-table bound and finiteness (same bullet) | pin `index_le`, `finiteIndex` | both declared in `GroupTheory/Coset/Table.lean` with the same four hypotheses as the equality | bullet's three names share one set of hypotheses | none |
| §4.2 *Needs:* line (changed) | the changed item and its neighbours | `index_eq_iff_injective` declared at the pin; `index_eq_of_check` in no file of the pinned Tau Ceti and no README of the repository | the item resolves | none |
| §1.2 sources (untouched) | References list | Bourbaki cited at lines 325, 341; no entry | missing entry | N01 |

The rows for untouched statements stand as in the previous review, of `1aad0c0`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.2 | CFSGBasicProperties §4.1 | yes | yes: presented groups, maps and rewriting | own layer, unchanged |
| §4.2 | Tau Ceti `TauCeti.CosetTable.index_eq_iff_injective` | yes (`GroupTheory/Coset/Table.lean`) | yes: index exactly `k` iff the named cosets are distinct, for a certified table | changed in this head |

The changed section cites no other roadmap.

- Library declarations opened at the pin: 4 (`TauCeti.CosetTable.index_eq_iff_injective`, `index_eq_iff_injective_of_edges`, `index_le`, `finiteIndex`, all in `GroupTheory/Coset/Table.lean`); the library's own example `Examples/GroupTheory/Coset/Recognition.lean` uses the first in the direction the README states.
- Source locators: none in the changed lines. The seeded sample (§§1.3, 2.4, 3.2, 3.3, 4.1, 4.3, 5.1, 6.4, 7.3, 7.5, 7.6, 8.5, 10.3, 10.4, 11.2) lies outside the two changed lines.
- Record against the merge base: README 27 lines added, 2 removed; 1 heading added (§8.5), none removed or retitled; 13 layers, none lacking; 0 Lean declarations changed. The 2 removed lines are the two §4.2 lines, each replaced by the same line with the corrected name.
- The other 68 changed lines are the generated progress and status files, identical to those on `main` (the folder differs from `main` only in the README).
- Pull request text against this head: title "Close 96 declared supplier gaps …" (89 citations + 7 consumer statements); "82 new units in 23 supplier roadmaps" with the row "CFSGBasicProperties | §8.5"; "README files (48) and seven Lean files" (the change has 48 README files and 7 `Suggested.lean` files); the LevelOne paragraph's citation of §8.5; the merge-order line for this roadmap. All agree with the head, except the omission in C01. The live description was read in full.
- Elaboration of `Suggested.lean`: 10 `sorry` warnings (lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124), nothing else.
- Automatic checks: all pass for this folder; the note on the bare `import Mathlib` is form only and raises nothing. Dependency check output: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlap report: no id dropped, none that only an open revision defines, no second adder of §8.5; the open pull requests it lists conflict with this one only in other roadmap folders, and the description gives the order for this folder.

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups; nothing shared (as in the previous review; the change touches no object).

Source independence: changed passages only: 2 passages (the coset-table bullet and the *Needs:* line of §4.2, each changed in one library name) compared with 0 sources, since neither carries a source locator; none shared; largest share in the changed passages: none, 0 locators changed; contents not compared, since no layer is added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), the source of the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; the roadmap itself formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and the source, p. 1.

## Not verifiable

- The seeded sample lies in text the change does not touch and was not reread in this incremental round.

## Source issues

- none

## For the human reviewers

- none
