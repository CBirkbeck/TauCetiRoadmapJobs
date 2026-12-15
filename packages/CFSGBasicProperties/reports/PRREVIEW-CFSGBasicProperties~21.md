# Review of CFSGBasicProperties (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `bdfdddf`: the folder is byte for byte as the previous review read it, and this round reads the pull request's title and description, which changed since (the title now counts 154 closed gaps, the description twelve Lean files). Both agree with this head: the counts recompute, and the paragraph on this roadmap (§8.5, its reference entry, the declaration name in §4.2) matches the folder's diff against the merge base. Accepted: no finding, no small correction, two format notes on untouched text carried over; nothing is left for a human to decide.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry, in a separate pull request if you prefer?

## N02 — Untouched text: ChevalleyGroups is cited in two styles

"Layers 2–5" in the *Needs:* lines of §§2.1 and 5.1 and the Layer 2 dependencies (lines 418, 512, 776), "C2–C5" in the build table (line 126), Scope and ownership (line 1590) and the supplier contract (line 1736). Both resolve and `main` has the same mixture; one style would save a reader the lookup.

## Previous findings

The previous report (of `bdfdddf`) had no finding and no small correction; it had two format notes.

- N01 (previous) — not repaired: no Bourbaki entry in the References; untouched text, repeated above as N01.
- N02 (previous) — not repaired: "Layers 2–5" and "C2–C5" both still used for ChevalleyGroups; untouched text, repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5 (average characteristic polynomial of `Co0`), which the description names as this roadmap's new unit | `t = 0`; `t = 1`; subgroup `{±1}` | constant term `1` = mean of `det`; value `5` = number of `j ∈ {0, 8, 12, 16, 24}`; `t²²` coefficient of `((t−1)²⁴ + (t+1)²⁴)/2` is `C(24,2) = 276` | agrees with the README (lines 1229–1250) | none |
| The title's and the description's "154" closed gap declarations | distinct gap labels lost per README between the merge base `72435ad` and this head | 155 tokens lost in 27 READMEs, none gained; one is a bare token with no slug (GanGrossPrasadUnitaryGroups: 35 tokens, 34 labels), so 154; `129 + 25 = 154` | consistent | none |
| "106 new units in 27 supplier roadmaps" | the description's own list of new units, summed line by line | 27 lines; 4+2+3+15+15+1+5+2+1+1+16+7+1+2+1+2+6+1+1+1+1+1+2+7+2+2+4 = 106; CFSGBasicProperties contributes §8.5 | consistent | none |
| "The pull request changes 51 README files and twelve Lean files" | files changed between the merge base and this head | 51 `README.md`, 12 `Suggested.lean`, nothing outside `TauCetiRoadmap/` | consistent | none |

The diff since `bdfdddf` changes no statement; the rows for untouched statements stand as in the previous review, of `bdfdddf`.

No section of the README changed since `bdfdddf`, so no changed section cites another roadmap and the table `| section | cites | found | states what is used? | note |` has no row.

- Folder change since `bdfdddf`: 0 lines. Against the merge base `72435ad`: 27 lines added and 2 removed, all in the README (three hunks: the name in the coset-table bullet and the *Needs:* line of §4.2, the new §8.5, its reference entry); 13 layers, none lacking or retitled; 0 Lean declarations changed.
- Pull request text against this head (the live description read, not only its quoted beginning): the paragraph on this roadmap says that §4.2 names `TauCeti.CosetTable.index_eq_iff_injective` where main names `TauCeti.CosetTable.index_eq_of_check`, statement unchanged, and that §8.5 and its reference entry are added: each matches a hunk of the diff. The list of new units has `CFSGBasicProperties: §8.5`; the sentence that LevelOneAutomorphicFormsForClassicalGroups' *Needs:* line reads `CFSGBasicProperties Layer 8 and §8.5` matches its line 2660; the shared-folders line names #5417 as the other pull request changing this folder, as the overlap report does.
- Citations of §8.5 resolved: LevelOneAutomorphicFormsForClassicalGroups lines 2643, 2660 and 2914, each for what §8.5 states.
- Library declarations opened at the pins: `TauCeti.CosetTable.index_eq_iff_injective` (`TauCeti/GroupTheory/Coset/Table.lean`; `index_eq_of_check` does not occur there), `TauCeti.ClassData` (`TauCeti/RepresentationTheory/CharacterTable/Dixon/ClassData/Basic.lean`), `LinearMap.trace_exteriorPower_map` (`TauCeti/LinearAlgebra/ExteriorPower/Trace.lean`), `FDRep.average_char_eq_finrank_invariants` (`Mathlib/RepresentationTheory/Character.lean`).
- Elaboration of `Suggested.lean`: 10 `sorry` warnings (lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124), nothing else.
- Automatic checks: all pass; the note on the bare `import Mathlib` is form only and raises nothing. Dependency check output: `depcheck: 29 roadmaps, 120 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlap report: no id dropped, none that only an open revision defines, no second adder of §8.5 (the two shared new ids it lists are in other suppliers' folders); the one other open pull request that changes this roadmap (#5417) merges cleanly with this one.

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups; nothing shared (as in the previous review; the README did not change).

Source independence: changed passages only: 0 passages compared with 0 sources (the folder did not change since `bdfdddf`); largest share in the changed passages: none, 0 locators changed; contents not compared, since no layer is added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), the source of the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; the roadmap itself formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and the source, p. 1.

## Not verifiable

- The seeded sample lies in text unchanged since `bdfdddf` and was not reread in this incremental round.
- The description's "28 consumer roadmaps" was not recounted roadmap by roadmap; the recount of gap labels finds 27 READMEs that lose a label.
- The description's paragraphs on the other folders were read only for the counts above; each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- none
