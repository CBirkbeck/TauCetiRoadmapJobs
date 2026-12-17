# Review of CFSGBasicProperties (pull request #4856 at 1fc8d0f)

**Verdict:** accepted

**Summary.** An incremental re-review of 41 changed lines since `86a2d65`: all of them are in the generated `PROGRESS.md` and `STATUS.md`, which came in with the merge of `main` and are identical to `main`'s copies at the new merge base; `README.md` and `Suggested.lean` are byte for byte as the previous review read them. The title and description, which now count 178 closed gaps and thirteen Lean files, agree with this head. Accepted: no finding, no small correction, two format notes on untouched text carried over; nothing is left for a human to decide.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry, in a separate pull request if you prefer?

## N02 — Untouched text: ChevalleyGroups is cited in two styles

"Layers 2–5" in the *Needs:* lines of §§2.1 and 5.1 and the Layer 2 dependencies (lines 418, 512, 776), "C2–C5" in the build table (line 126) and Scope and ownership (line 1590). Both resolve and `main` has the same mixture; one style would save a reader the lookup.

## Previous findings

The previous report (of `86a2d65`) had no finding and no small correction; it had two format notes.

- N01 (previous) — not repaired: no Bourbaki entry in the References; untouched text, repeated above as N01.
- N02 (previous) — not repaired: "Layers 2–5" and "C2–C5" both still used for ChevalleyGroups; untouched text, repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §7.6 Check (README line 1014), `2·|Fi₂₂|·31671 = |Fi₂₃|`, which the changed progress text cites for the 31671-point model | `|Fi₂₃|` from `2¹⁸·3¹³·5²·7·11·13·17·23`; divided by 31671; `2·|Fi₂₂|` | `4089470473293004800`; quotient `129123503308800 = 2·2¹⁷·3⁹·5²·7·11·13` | agrees with the README and with the status text's order | none |
| §8.2–§8.3 and §9 (README lines 1166, 1181, 1197, 1283): 196560 minimal vectors, 98280 antipodal pairs, cited by the changed text on the short elements of `Q_x` and the module `98280_x` | halved | `196560 / 2 = 98280`, "two above each type-2 class" | consistent | none |
| Order of the `²G₂` fixed points, `q³(q³ + 1)(q − 1)`, named in the changed status text | `q = 3` against `|PΓL₂(8)|` | `27·28·2 = 1512 = 3·504` | consistent | none |
| The title's and description's "178" closed gap declarations | the description's own split; distinct gap labels lost per README between the merge base `b7f7393` and this head | `135 + 43 = 178`; 181 labels lost in 27 READMEs, none gained; the 3 above 178 are the two the description says are "not counted above" and the one it says is "not needed" | consistent | none |
| "51 README files and thirteen Lean files" | files changed between the merge base and this head | 51 `README.md`, 13 `Suggested.lean`, nothing outside `TauCetiRoadmap/` | consistent | none |

The diff since `86a2d65` changes no statement; the rows for untouched statements stand as in the previous review, of `86a2d65`.

No section of the README changed since `86a2d65`, so no changed section cites another roadmap and the table `| section | cites | found | states what is used? | note |` has no row.

- Folder change since `86a2d65`: 41 lines, in `PROGRESS.md` (9 added) and `STATUS.md` (15 added, 17 removed); from the merge base `b7f7393` to this head the folder differs in the README alone, 27 lines added and 2 removed (the declaration name in §4.2 twice, the new §8.5, its reference entry); 13 layers, none lacking or retitled; 0 Lean declarations changed.
- Pull request text against this head (the live description read): the paragraph on this roadmap (§8.5, its reference entry, `TauCeti.CosetTable.index_eq_iff_injective` in §4.2) matches the three hunks; the list of new units has `CFSGBasicProperties: §8.5`; the shared-folders line names #5417.
- Source locator reopened: Chenevier–Taïbi formula (1) (`38e2e760…` line 26) reads `t²⁴ + t¹⁶ + t¹² + t⁸ + 1`, with the consequence for `g ∈ {8, 12, 16, 24}` at lines 27–35, as §8.5 states.
- Citations of §8.5 resolved: LevelOneAutomorphicFormsForClassicalGroups lines 2643, 2660 and 2914.
- Library declaration reopened at the pin: `TauCeti.CosetTable.index_eq_iff_injective` (`TauCeti/GroupTheory/Coset/Table.lean`); `index_eq_of_check` does not occur there.
- Elaboration of `Suggested.lean`: 10 `sorry` warnings (lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124), nothing else.
- Automatic checks: all pass; the note on the bare `import Mathlib` is form only and raises nothing. Dependency check output: `depcheck: 41 roadmaps, 142 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlap report: no id dropped, none that only an open revision defines, no second adder of §8.5 (the four shared new ids it lists are in other suppliers' folders); the one other open pull request that changes this roadmap (#5417) merges cleanly with this one.

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups; nothing shared (as in the previous review; the README did not change).

Source independence: changed passages only: 0 passages compared with 0 sources (the changed lines are generated progress and status text that cites no source locator); largest share in the changed passages: none, 0 locators changed; contents not compared, since no layer is added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), the source of the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; the roadmap itself formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and the source, p. 1.

Scope: mainstream mathematics — the revision adds one unit, §8.5 (finite group theory), stated as formula (1) of Chenevier–Taïbi, L'Enseignement Mathématique 68 (2022), 61–98 (venue from the EMS Press listing found by search; text read in arXiv:1907.08781v1); the authors are not the pull request's author; LevelOneAutomorphicFormsForClassicalGroups §8 consumes it.

## Not verifiable

- The seeded sample lies in text unchanged since `86a2d65` and was not reread in this incremental round.
- The description's "28 consumer roadmaps" and "106 new units in 27 supplier roadmaps" were not recounted; the recount of gap labels finds 27 READMEs that lose a label.
- The description's paragraphs on the other folders were read only for the counts above; each folder has a review of its own.
- The claims of the generated `PROGRESS.md` and `STATUS.md` about what the library proved were not checked against the library beyond the three numerical rows above: they are `main`'s text, not this pull request's.

## Source issues

- none

## For the human reviewers

- none
