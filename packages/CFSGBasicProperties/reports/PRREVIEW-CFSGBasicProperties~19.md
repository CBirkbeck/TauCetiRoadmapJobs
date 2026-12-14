# Review of CFSGBasicProperties (pull request #4856 at a2703e5)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `a3c0f35`: the folder is unchanged, and this round read the pull request's title and description against this head. What they say of this roadmap is true (the new §8.5 and its citation from LevelOneAutomorphicFormsForClassicalGroups), and the title's count of 149 closed declarations and the description's "51 README files and eight Lean files" agree with a recount. Accepted: no finding, no small correction, two format notes on untouched text carried over; nothing is left for a human to decide.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry, in a separate pull request if you prefer?

## N02 — Untouched text: ChevalleyGroups is cited in two styles

"Layers 2–5" in the *Needs:* lines of §§2.1 and 5.1 and the Layer 2 dependencies (lines 418, 512, 776), "C2–C5" in the build table (line 126), Scope and ownership (line 1590) and the supplier contract (line 1736). Both resolve and `main` has the same mixture; one style would save a reader the lookup.

## Previous findings

The previous report (of `a3c0f35`) had no finding and no small correction; it had two format notes.

- N01 (previous) — not repaired: no Bourbaki entry in the References; untouched text, repeated above as N01.
- N02 (previous) — not repaired: "Layers 2–5" and "C2–C5" both still used for ChevalleyGroups; untouched text, repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5, as the description words it (conjugacy classes of `Co0`, average characteristic polynomial, CT19a formula (1)) | `t = 0`; `t = 1`; subgroup `{±1}` in the first Check | constant term `1` = mean of `det`; value `5` = number of `j ∈ {0, 8, 12, 16, 24}`; `t²²` coefficient of `((t−1)²⁴ + (t+1)²⁴)/2` is `C(24,2) = 276` | agrees with the README (lines 1229–1250) | none |
| The title's "Close 149 declared supplier gaps" | label–README pairs lost between the merge base `66d1f26` and this head; the description's own sum | 150 tokens lost in 27 READMEs, one of them a bare token with no slug (GanGrossPrasadUnitaryGroups: 35 tokens, 34 labels), so 149; 0 added; `128 + 21 = 149`, `107 + 21 = 128` | consistent | none |

The diff changes no statement; the rows for untouched statements stand as in the previous review, of `a3c0f35`.

No section of the README changed since `a3c0f35`, so no changed section cites another roadmap and the table `| section | cites | found | states what is used? | note |` has no row.

- Folder change since `a3c0f35`: 0 lines. Against the merge base `66d1f26`: 27 lines added and 2 removed, all in the README; one heading added (§8.5); 13 layers, none lacking or retitled; 0 Lean declarations changed.
- Pull request text against this head: the title's 149 recounted (above); "The pull request changes 51 README files and eight Lean files" matches the diff against the merge base (51 and 8); the sentence on conway-group-average-charpoly ("CFSGBasicProperties' new §8.5 (the conjugacy classes of `Co0` and its average characteristic polynomial, CT19a formula (1))") matches the heading and statement of §8.5 and its reference entry.
- Citations of §8.5 resolved: LevelOneAutomorphicFormsForClassicalGroups cites it at lines 2643, 2660 and 2914, each for what §8.5 states.
- Library declarations opened at the pins: 4 (`TauCeti.CosetTable.index_eq_iff_injective`, `TauCeti/GroupTheory/Coset/Table.lean`; `LinearMap.trace_exteriorPower_map`, `TauCeti/LinearAlgebra/ExteriorPower/Trace.lean`; `TauCeti.ClassData`, `TauCeti/RepresentationTheory/CharacterTable/Dixon/ClassData/Basic.lean`; `FDRep.average_char_eq_finrank_invariants`, `Mathlib/RepresentationTheory/Character.lean`); `index_eq_of_check` occurs neither at the pin nor in the README.
- Elaboration of `Suggested.lean`: 10 `sorry` warnings (lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124), nothing else.
- Automatic checks: all pass; the note on the bare `import Mathlib` is form only and raises nothing. Dependency check output: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlap report: no id dropped, none that only an open revision defines, no second adder of §8.5; the one other open pull request that changes this roadmap (#5417) merges cleanly with this one.

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups; nothing shared (as in the previous review; the README did not change).

Source independence: changed passages only: 0 passages compared with 0 sources (the folder did not change since `a3c0f35`); largest share in the changed passages: none, 0 locators changed; contents not compared, since no layer is added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), the source of the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; the roadmap itself formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and the source, p. 1.

## Not verifiable

- The seeded sample lies in text unchanged since `a3c0f35` and was not reread in this incremental round.
- The description was read up to where its quoted text is cut (in the paragraph on ArithmeticLocallySymmetricSpaces); what follows, including the paragraph on this roadmap's coset-table citation that the previous review matched to the diff, was not reread.
- The description's unit counts (106 new units in 27 suppliers, 28 consumer roadmaps) were not recounted unit by unit; the recount of gap labels finds 27 READMEs that lose a label.

## Source issues

- none

## For the human reviewers

- none
