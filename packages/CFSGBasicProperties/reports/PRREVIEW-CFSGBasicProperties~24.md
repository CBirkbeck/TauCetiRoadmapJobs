# Review of CFSGBasicProperties (pull request #4856 at 07d4593)

**Verdict:** accepted

**Summary.** An incremental re-review of 41 changed lines since `1fc8d0f`: all of them are in the generated `PROGRESS.md` and `STATUS.md`, which came in with the merge of `main` and are identical to `main`'s copies at the new merge base; `README.md` and `Suggested.lean` are byte for byte as the previous review read them. The title and description now count 183 closed gaps and fourteen Lean files: they describe the pull request one commit after this head (`8d7ec26`, which changes only BorelRegulators), and what they say of this roadmap agrees with this head. Accepted: no finding, no small correction, two format notes on untouched text carried over; nothing is left for a human to decide.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry, in a separate pull request if you prefer?

## N02 — Untouched text: ChevalleyGroups is cited in two styles

"Layers 2–5" in the *Needs:* lines of §§2.1 and 5.1 and the Layer 2 dependencies (lines 418, 512, 776), "C2–C5" in the build table (line 126), Scope and ownership (line 1590) and the supplier contracts (line 1736). Both resolve and `main` has the same mixture; one style would save a reader the lookup.

## Previous findings

The previous report (of `1fc8d0f`) had no finding and no small correction; it had two format notes.

- N01 (previous) — not repaired: no Bourbaki entry in the References; untouched text, repeated above as N01.
- N02 (previous) — not repaired: "Layers 2–5" and "C2–C5" both still used for ChevalleyGroups; untouched text, repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §5.1 Check (README line 783), `|²G₂(q)| = q³(q³ + 1)(q − 1)`, which the changed progress text cites for the simple Ree groups, `m ≥ 1` | `q = 27` (`m = 1`); `q = 3` (`m = 0`, excluded) | `27³·(27³ + 1)·26 = 10073444472`; at `q = 3`: `27·28·2 = 1512 = 3·504`, not simple | agrees with the README; the bound `m ≥ 1` is needed | none |
| §7 Check (README line 983), `35942400 · 4060 = |Ru|`, cited by the changed text on the 4060-point Rudvalis model | product; `2¹⁴·3³·5³·7·13·29` | both `145926144000` | agrees with the README and the progress text | none |
| §8.2 (README lines 1166, 1197): 196560 minimal vectors, cited by the changed text on `2²⁴.Co₁` acting transitively on the short elements with stabilizer of order `2²³·|Co₂|` | orbit–stabilizer with `|Co₁| = 2²¹·3⁹·5⁴·7²·11·13·23`, `|Co₂| = 2¹⁸·3⁶·5³·7·11·23` | `2²⁴·4157776806543360000 / (2²³·42305421312000) = 196560`, remainder 0 | consistent | none |
| The description's "51 README files and fourteen Lean files" | files changed between the merge base `5cf9e1b` and this head, and at the head `8d7ec26` | this head: 51 `README.md`, 13 `Suggested.lean`; at `8d7ec26`: 51 and 14 (BorelRegulators added) | right for `8d7ec26`; this folder is identical at both | none |

The diff since `1fc8d0f` changes no statement; the rows for untouched statements stand as in the previous review, of `1fc8d0f`.

No section of the README changed since `1fc8d0f`, so no changed section cites another roadmap and the table `| section | cites | found | states what is used? | note |` has no row.

- Folder change since `1fc8d0f`: 41 lines, in `PROGRESS.md` (9 added) and `STATUS.md` (16 added, 16 removed); both files, and `Suggested.lean`, are identical to the merge base `5cf9e1b`; from the merge base to this head the folder differs in the README alone, 27 lines added and 2 removed (the declaration name in §4.2 twice, §8.5, its reference entry); 13 layers, none lacking or retitled; 0 Lean declarations changed.
- Pull request text against this head (the live description read): the paragraph on this roadmap (§8.5, its reference entry, `TauCeti.CosetTable.index_eq_iff_injective` in §4.2) matches the three hunks; the list of new units has `CFSGBasicProperties: §8.5`; the shared-folders line names #5417. Nothing outside `TauCetiRoadmap/` differs from the merge base.
- The description's counts "183" and "fourteen" and its sentence on BorelRegulators' `Suggested.lean` describe `8d7ec26`, one commit after this head, whose diff against this head touches only `TauCetiRoadmap/BorelRegulators/`; no remark is raised on them here.
- Elaboration of `Suggested.lean`: 10 `sorry` warnings (lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124), nothing else.
- Automatic checks: all passed in the worker's run; the note on the bare `import Mathlib` is form only and raises nothing. Dependency check output: `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlap report: no id dropped, none that only an open revision defines, no second adder of §8.5 (the four shared new ids it lists are in other suppliers' folders); the one other open pull request that changes this roadmap (#5417) merges cleanly with this one.

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups; nothing shared (as in the previous review; the README did not change).

Source independence: changed passages only: 0 passages compared with 0 sources (the changed lines are generated progress and status text that cites no source locator); largest share in the changed passages: none, 0 locators changed; contents not compared, since no layer is added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), the source of the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; the roadmap itself formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and the source, p. 1.

Scope: mainstream mathematics — the revision adds one unit, §8.5 (finite group theory), stated as formula (1) of Chenevier–Taïbi, L'Enseignement Mathématique 68 (2022), 61–98 (venue from the EMS Press listing found by search; text read in arXiv:1907.08781v1); the authors are not the pull request's author; LevelOneAutomorphicFormsForClassicalGroups §8 consumes it.

## Not verifiable

- The seeded sample lies in text unchanged since `1fc8d0f` and was not reread in this incremental round.
- The description's "183" closed declarations, "28 consumer roadmaps" and "106 new units in 27 supplier roadmaps" were not recounted; a count of distinct gap labels finds 27 READMEs that lose a label at this head.
- The description's paragraphs on the other folders were not checked: each folder has a review of its own.
- The claims of the generated `PROGRESS.md` and `STATUS.md` about what the library proved were not checked against the library beyond the three numerical rows above: they are `main`'s text, not this pull request's.

## Source issues

- none

## For the human reviewers

- none
