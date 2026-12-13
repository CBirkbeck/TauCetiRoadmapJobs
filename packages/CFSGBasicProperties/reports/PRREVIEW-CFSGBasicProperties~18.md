# Review of CFSGBasicProperties (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 57 lines changed since `6844336`: all of them are in the generated `PROGRESS.md` and `STATUS.md`, which the merge of `main` brought in and which are byte for byte `main`'s; the README and `Suggested.lean` are unchanged. The previous small correction is repaired (the description now says that the contract integral-spinor-norm-units is closed on `main`), and what the title and description say of this roadmap is true at this head. Accepted: no finding, no small correction, two format notes on untouched text carried over; nothing is left for a human to decide.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry, in a separate pull request if you prefer?

## N02 — Untouched text: ChevalleyGroups is cited in two styles

"Layers 2–5" in the *Needs:* lines of §§2.1 and 5.1 and the Layer 2 dependencies (lines 418, 512, 776), "C2–C5" in the build table (line 126), Scope and ownership and the supplier contract. Both resolve and `main` has the same mixture; one style would save a reader the lookup.

## Previous findings

The previous report (of `6844336`) had no finding; it had one small correction and two format notes.

- C01 (previous) — repaired: the bullet on LevelOneAutomorphicFormsForClassicalGroups now ends "the roadmap declares no supplier gap; its contract integral-spinor-norm-units is closed on `main` by #4811".
- N01 (previous) — not repaired: no Bourbaki entry in the References; untouched text, repeated above as N01.
- N02 (previous) — not repaired: "Layers 2–5" and "C2–C5" both still used for ChevalleyGroups; untouched text, repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §5.2 Check on the Tits group, which the changed status text cites ("the 1600-point Tits model") | `q = 2` in the order formula; the point stabilizer `L₃(3):2` | `2¹²·65·15·9·1 = 35942400`; half is `17971200 = 2¹¹·3³·5²·13`; `17971200/1600 = 11232 = 2·5616 = 2·|L₃(3)|` | agrees with the README Check (lines 809–811) | none |
| The ATLAS order of `Suz` (Layer 6), which the changed progress and status text cite as 448345497600 on 1782 points | prime factorisation; point stabilizer `G₂(4)` | `2¹³·3⁷·5²·7·11·13 = 448345497600`; `|G₂(4)|·1782 = 251596800·1782 = 448345497600` | consistent | none |
| The norm-8 classes of `Λ/2Λ` (§§8.2, 8.4), cited in the changed status text as 8292375 | count of norm-8 vectors over frames of 48; the full class count | `398034000/48 = 8292375`, remainder 0; `1 + 196560/2 + 16773120/2 + 8292375 = 2²⁴` | consistent | none |
| §8.5 as the description words it (the conjugacy classes of `Co0`, average characteristic polynomial, CT19a formula (1)) | `t = 0`; `t = 1` on `t²⁴ + t¹⁶ + t¹² + t⁸ + 1` | constant term `1` = mean of `det`; value `5` = number of degrees `j ∈ {0, 8, 12, 16, 24}` with an invariant line | agrees with the README | none |

The diff changes no statement; the rows for untouched statements stand as in the previous review, of `6844336`.

No section of the README changed since `6844336`, so no changed section cites another roadmap and the table `| section | cites | found | states what is used? | note |` has no row.

- Folder change since `6844336`: 57 lines, 9 in `PROGRESS.md` and 48 in `STATUS.md`, both generated; `PROGRESS.md`, `STATUS.md` and `Suggested.lean` at this head are identical to `main`'s. Against the merge base `66d1f26`: 27 lines added and 2 removed, all in the README; one heading added (§8.5); 13 layers, none lacking or retitled; 0 Lean declarations changed.
- Pull request text against this head (the full description, 65,951 characters with the title): the paragraph on this roadmap (§8.5, its reference entry, `TauCeti.CosetTable.index_eq_iff_injective` in the coset-table bullet and the *Needs:* line of §4.2, statement of §4.2 unchanged) matches the diff line for line; the supplier table has the row "CFSGBasicProperties, §8.5"; "Close 139" agrees with a recount (139 label–roadmap pairs removed in 27 READMEs, 0 added; 121 citations + 18 consumer statements = 139); "README files (51) and seven Lean files" matches the diff against the merge base (51 and 7); the sentence that a *Needs:* line of Layer 8 of LevelOneAutomorphicFormsForClassicalGroups now reads "CFSGBasicProperties Layer 8 and §8.5" is true (its line 2660); the description names #5417 as also changing this roadmap.
- Citations of §8.5 resolved: LevelOneAutomorphicFormsForClassicalGroups cites it at lines 2643, 2660 and 2914, each for the conjugacy classes of `Co0` and the average characteristic polynomial, which §8.5 states.
- Library declarations opened at the pins: 1 (`TauCeti.CosetTable.index_eq_iff_injective`, `TauCeti/GroupTheory/Coset/Table.lean`; `index_eq_of_check` occurs neither at the pin nor in the README at this head).
- Elaboration of `Suggested.lean`: 10 `sorry` warnings (lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124), nothing else.
- Automatic checks: all pass; the note on the bare `import Mathlib` is form only and raises nothing. Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlap report: no id dropped, none that only an open revision defines, no second adder of §8.5; the one other open pull request that changes this roadmap (#5417) merges cleanly with this one and the description names it.

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups; nothing shared (as in the previous review; the README did not change).

Source independence: changed passages only: 0 passages compared with 0 sources (the change since `6844336` is generated progress and status text, with no source locator); largest share in the changed passages: none, 0 locators changed; contents not compared, since no layer is added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), the source of the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; the roadmap itself formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and the source, p. 1.

## Not verifiable

- The seeded sample lies in text unchanged since `6844336` and was not reread in this incremental round.
- The description's unit counts (106 new units in 27 suppliers, 28 consumer roadmaps) were not recounted unit by unit; the recount of gap labels finds 27 READMEs that lose a label.
- The links of the generated `PROGRESS.md` and `STATUS.md` into the Tau Ceti documentation were not followed; both files are `main`'s.

## Source issues

- none

## For the human reviewers

- none
