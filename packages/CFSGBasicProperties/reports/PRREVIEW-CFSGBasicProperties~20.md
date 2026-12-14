# Review of CFSGBasicProperties (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of 51 changed lines since `a2703e5`: the head merges `main`, and the only change in the folder is main's own regenerated `STATUS.md` and `PROGRESS.md`; `README.md` and `Suggested.lean` are byte for byte as the previous review read them, and against the new merge base the pull request still changes only the README (§8.5, its reference entry, and the declaration name in §4.2). The title and description still describe this head. Accepted: no finding, no small correction, two format notes on untouched text carried over; nothing is left for a human to decide.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry, in a separate pull request if you prefer?

## N02 — Untouched text: ChevalleyGroups is cited in two styles

"Layers 2–5" in the *Needs:* lines of §§2.1 and 5.1 and the Layer 2 dependencies (lines 418, 512, 776), "C2–C5" in the build table (line 126), Scope and ownership (line 1590) and the supplier contract (line 1736). Both resolve and `main` has the same mixture; one style would save a reader the lookup.

## Previous findings

The previous report (of `a2703e5`) had no finding and no small correction; it had two format notes.

- N01 (previous) — not repaired: no Bourbaki entry in the References; untouched text, repeated above as N01.
- N02 (previous) — not repaired: "Layers 2–5" and "C2–C5" both still used for ChevalleyGroups; untouched text, repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5 (average characteristic polynomial of `Co0`), cited by the description and by LevelOneAutomorphicFormsForClassicalGroups | `t = 0`; `t = 1`; subgroup `{±1}` | constant term `1` = mean of `det`; value `5` = number of `j ∈ {0, 8, 12, 16, 24}`; `t²²` coefficient of `((t−1)²⁴ + (t+1)²⁴)/2` is `C(24,2) = 276` | agrees with the README (lines 1229–1250) | none |
| `STATUS.md` (generated, changed by the merge): the number of norm-8 classes of `Λ/2Λ` is `3⁶·5³·7·13`; `Co₁` has half the order of `Co₀` | the product; the orbit formula; the quotient | `729·125·7·13 = 8292375`; `2¹²·244823040·8292375 = 8315553613086720000 = 2²²·3⁹·5⁴·7²·11·13·23`; half is `4157776806543360000` | the three values agree with one another | none |
| The title's "Close 149 declared supplier gaps" | distinct gap labels lost per README between the merge base `72435ad` and this head | 150 tokens lost in 27 READMEs, one a bare token with no slug (GanGrossPrasadUnitaryGroups: 35 tokens, 34 labels), so 149; `128 + 21 = 149` | consistent | none |

The diff changes no statement; the rows for untouched statements stand as in the previous review, of `a2703e5`.

No section of the README changed since `a2703e5`, so no changed section cites another roadmap and the table `| section | cites | found | states what is used? | note |` has no row.

- Folder change since `a2703e5`: 51 lines, all in `STATUS.md` (44) and `PROGRESS.md` (7), both identical to the files on `main`; `README.md` and `Suggested.lean` unchanged. Against the merge base `72435ad`: 27 lines added and 2 removed, all in the README; one heading added (§8.5); 13 layers, none lacking or retitled; 0 Lean declarations changed.
- Pull request text against this head: "The pull request changes 51 README files and eight Lean files" matches the diff against the merge base (51 and 8, of 59 files); the paragraph on this roadmap (§8.5 and its reference entry; §4.2 naming `TauCeti.CosetTable.index_eq_iff_injective` where main names `TauCeti.CosetTable.index_eq_of_check`) matches the three hunks of the README diff; the sentence that LevelOneAutomorphicFormsForClassicalGroups' *Needs:* line now reads `CFSGBasicProperties Layer 8 and §8.5` matches its line 2660. The live description was read in full for the sentences on this roadmap and on the counts.
- Citations of §8.5 resolved: LevelOneAutomorphicFormsForClassicalGroups lines 2643, 2660 and 2914, each for what §8.5 states.
- Library declarations opened at the pins (unchanged since `a2703e5`): 1 reopened, `TauCeti.CosetTable.index_eq_iff_injective` (`TauCeti/GroupTheory/Coset/Table.lean`); `index_eq_of_check` occurs neither in that file nor in the README.
- Elaboration of `Suggested.lean`: 10 `sorry` warnings (lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124), nothing else.
- Automatic checks: all pass; the note on the bare `import Mathlib` is form only and raises nothing. Dependency check output: `depcheck: 24 roadmaps, 102 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlap report: no id dropped, none that only an open revision defines, no second adder of §8.5 (the two shared new ids it lists are in other suppliers' folders); the one other open pull request that changes this roadmap (#5417) merges cleanly with this one.

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups; nothing shared (as in the previous review; the README did not change).

Source independence: changed passages only: 0 passages compared with 0 sources (the change since `a2703e5` is two generated files taken from `main`, with no source locator); largest share in the changed passages: none, 0 locators changed; contents not compared, since no layer is added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), the source of the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; the roadmap itself formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and the source, p. 1.

## Not verifiable

- The seeded sample lies in text unchanged since `a2703e5` and was not reread in this incremental round.
- The description's unit counts (106 new units in 27 suppliers, 28 consumer roadmaps) were not recounted unit by unit; the recount of gap labels finds 27 READMEs that lose a label.
- The prose of `STATUS.md` and `PROGRESS.md` is generated on `main` and reports the state of the library after the pin; beyond the arithmetic values in the table it was not checked against the library.

## Source issues

- none

## For the human reviewers

- none
