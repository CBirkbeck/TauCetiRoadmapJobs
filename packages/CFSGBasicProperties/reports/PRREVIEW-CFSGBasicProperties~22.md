# Review of CFSGBasicProperties (pull request #4856 at 86a2d65)

**Verdict:** accepted

**Summary.** An incremental re-review of 70 changed lines since `05a3627`: all of them are in the generated `PROGRESS.md` and `STATUS.md`, which came in with the merge of `main` and are identical to `main`'s copies at the new merge base; `README.md` and `Suggested.lean` are byte for byte as the previous review read them. The title and description, which now count 174 closed gaps, agree with this head. Accepted: no finding, no small correction, two format notes on untouched text carried over; nothing is left for a human to decide.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry, in a separate pull request if you prefer?

## N02 — Untouched text: ChevalleyGroups is cited in two styles

"Layers 2–5" in the *Needs:* lines of §§2.1 and 5.1 and the Layer 2 dependencies (lines 418, 512, 776), "C2–C5" in the build table (line 126), Scope and ownership (line 1590) and the supplier contract (line 1736). Both resolve and `main` has the same mixture; one style would save a reader the lookup.

## Previous findings

The previous report (of `05a3627`) had no finding and no small correction; it had two format notes.

- N01 (previous) — not repaired: no Bourbaki entry in the References; untouched text, repeated above as N01.
- N02 (previous) — not repaired: "Layers 2–5" and "C2–C5" both still used for ChevalleyGroups; untouched text, repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.2–§8.3 (`|Co₁| / |Co₂| = 98280`, README line 1216), which the changed status text cites for the `Co₁` presentation bound | `|Co0|` from its factorisation; halved; divided by `|Co₂|` | `2²²·3⁹·5⁴·7²·11·13·23 = 8315553613086720000`; half is `4157776806543360000`; over `42305421312000` gives `98280` | agrees with the README and with the status text's "index at most 98280" | none |
| Degrees of the permutation models the changed progress text names (README lines 868, 917, 1114) | `|Suz|/|G₂(4)|`; `|Co₂|/|U₆(2):2|`; `|Fi₂₂|/|2·U₆(2)|`; `|J₃|/6156` | `1782`; `2300`; `3510`; `8160 = |L₂(16):2|` | consistent | none |
| The title's and the description's "174" closed gap declarations | distinct gap labels lost per README between the merge base `05dde72` and this head | 174 labels lost in 27 READMEs, none gained; the description's `132 + 42 = 174` | consistent | none |
| "106 new units in 27 supplier roadmaps"; "51 README files and twelve Lean files" | the description's list of new units; files changed between the merge base and this head | 27 lines in the list, `CFSGBasicProperties: §8.5` among them; 51 `README.md`, 12 `Suggested.lean`, nothing outside `TauCetiRoadmap/` | consistent | none |

The diff since `05a3627` changes no statement; the rows for untouched statements stand as in the previous review, of `05a3627`.

No section of the README changed since `05a3627`, so no changed section cites another roadmap and the table `| section | cites | found | states what is used? | note |` has no row.

- Folder change since `05a3627`: 70 lines, in `PROGRESS.md` (25 added) and `STATUS.md` (23 added, 22 removed); both files equal `main`'s at the merge base `05dde72`, so the pull request's own change to the folder is still the README alone, 27 lines added and 2 removed (the declaration name in §4.2 twice, the new §8.5, its reference entry); 13 layers, none lacking or retitled; 0 Lean declarations changed.
- Pull request text against this head (the live description read): the paragraph on this roadmap (§8.5, its reference entry, `TauCeti.CosetTable.index_eq_iff_injective` in §4.2 with the statement unchanged) matches the three hunks; the list of new units has `CFSGBasicProperties: §8.5`; the shared-folders line names #5417.
- Citations of §8.5 resolved: LevelOneAutomorphicFormsForClassicalGroups lines 2643, 2660 and 2914, as before.
- Library declaration reopened at the pin: `TauCeti.CosetTable.index_eq_iff_injective` (`TauCeti/GroupTheory/Coset/Table.lean`); `index_eq_of_check` does not occur there.
- Elaboration of `Suggested.lean`: 10 `sorry` warnings (lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124), nothing else.
- Automatic checks: all pass; the note on the bare `import Mathlib` is form only and raises nothing. Dependency check output: `depcheck: 38 roadmaps, 145 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlap report: no id dropped, none that only an open revision defines, no second adder of §8.5 (the four shared new ids it lists are in other suppliers' folders); the one other open pull request that changes this roadmap (#5417) merges cleanly with this one.

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups; nothing shared (as in the previous review; the README did not change).

Source independence: changed passages only: 0 passages compared with 0 sources (the changed lines are generated progress and status text that cites no source locator); largest share in the changed passages: none, 0 locators changed; contents not compared, since no layer is added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), the source of the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; the roadmap itself formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and the source, p. 1.

## Not verifiable

- The seeded sample lies in text unchanged since `05a3627` and was not reread in this incremental round.
- The description's "28 consumer roadmaps" was not recounted roadmap by roadmap; the recount of gap labels finds 27 READMEs that lose a label.
- The description's paragraphs on the other folders were read only for the counts above; each folder has a review of its own.
- The claims of the generated `PROGRESS.md` and `STATUS.md` about what the library proved were not checked against the library: they are `main`'s text, not this pull request's.

## Source issues

- none

## For the human reviewers

- none
